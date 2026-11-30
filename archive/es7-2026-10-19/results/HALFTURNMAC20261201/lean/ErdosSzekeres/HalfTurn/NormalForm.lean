import ErdosSzekeres.HalfTurn.Geometry
import Mathlib.Analysis.Convex.KreinMilman
import Mathlib.Analysis.Convex.Topology
import Mathlib.Data.Finset.Sort
import Mathlib.Logic.Equiv.Fin.Basic

/-! The angular labelling used by the central-34 encoder. The angle order is
expressed by a quotient on one open half-plane, so the proof uses exact real arithmetic. -/

namespace ErdosSzekeres.HalfTurn

private def proj (c a p : Point) : ℝ :=
  (a 0 - c 0) * (p 0 - c 0) + (a 1 - c 1) * (p 1 - c 1)

private noncomputable def angleKey (c a p : Point) : ℝ := -proj c a p / orient c a p

private theorem proj_pos {c a : Point} (hne : a ≠ c) : 0 < proj c a a := by
  have diff : a 0 - c 0 ≠ 0 ∨ a 1 - c 1 ≠ 0 := by
    by_contra! h
    apply hne
    funext i
    fin_cases i
    · exact sub_eq_zero.mp h.1
    · exact sub_eq_zero.mp h.2
  unfold proj
  rcases diff with h | h
  · nlinarith [sq_pos_of_ne_zero h, sq_nonneg (a 1 - c 1)]
  · nlinarith [sq_pos_of_ne_zero h, sq_nonneg (a 0 - c 0)]

private theorem angleKey_lt {c a p q : Point} (ha : a ≠ c)
    (hp : 0 < orient c a p) (hq : 0 < orient c a q) :
    angleKey c a p < angleKey c a q ↔ 0 < orient c p q := by
  have det : proj c a p * orient c a q - proj c a q * orient c a p =
      proj c a a * orient c p q := by unfold proj orient; ring
  unfold angleKey
  rw [div_lt_div_iff₀ hp hq]
  constructor
  · intro h
    apply (mul_pos_iff_of_pos_left (proj_pos ha)).mp
    linarith
  · intro h
    have := mul_pos (proj_pos ha) h
    linarith

private theorem key_injective {S : Finset Point} {c a : Point} (gp : GeneralPosition S)
    (hc : c ∉ S) (closed : ∀ x ∈ S, reflect c x ∈ S) (ha : a ∈ S) :
    Set.InjOn (angleKey c a) (leftPoints S c a) := by
  intro p hp q hq eq
  obtain ⟨pm, pl⟩ := mem_leftPoints.mp hp
  obtain ⟨qm, ql⟩ := mem_leftPoints.mp hq
  have ac : a ≠ c := fun e ↦ hc (e ▸ ha)
  by_contra ne
  have z : orient c p q = 0 := by
    apply le_antisymm
    · exact le_of_not_gt (fun h ↦ ((angleKey_lt ac pl ql).2 h).ne eq)
    · apply le_of_not_gt
      intro neg
      have pos : 0 < orient c q p := by rw [orient_swap c p q]; linarith
      exact ((angleKey_lt ac ql pl).2 pos).ne eq.symm
  have antipode := (center_zero_iff gp hc closed pm qm ne).mp z
  rw [antipode, orient_center_reflect_right] at ql
  linarith

/-- The even-indexed members of the 17 pairs, in strictly increasing angular order from `a`. -/
structure NormalAt (S : Finset Point) (c a : Point) (r : Fin 17 → Point) : Prop where
  first : r 0 = a
  mem : ∀ i, r i ∈ S
  ordered : ∀ i j, i < j → 0 < orient c (r i) (r j)

theorem exists_normalAt {S : Finset Point} {c a : Point} (gp : GeneralPosition S)
    (card : S.card = 34) (closed : ∀ p ∈ S, reflect c p ∈ S) (ha : a ∈ S) :
    ∃ r, NormalAt S c a r := by
  classical
  have hc := center_not_mem gp (by omega) closed
  have ac : a ≠ c := fun e ↦ hc (e ▸ ha)
  let U := leftPoints S c a
  let keys := U.image (angleKey c a)
  have size : keys.card = 16 :=
    (Finset.card_image_of_injOn (key_injective gp hc closed ha)).trans (leftPoints_card gp card closed ha)
  let key := keys.orderEmbOfFin size
  have lift (i : Fin 16) : ∃ p ∈ U, angleKey c a p = key i :=
    Finset.mem_image.mp (keys.orderEmbOfFin_mem size i)
  choose g hg hkey using lift
  refine ⟨Fin.cons a g, rfl, ?_, ?_⟩
  · exact Fin.cases ha fun i ↦ (mem_leftPoints.mp (hg i)).1
  · intro i j
    cases i using Fin.cases with
    | zero =>
      cases j using Fin.cases with
      | zero => exact fun h ↦ (lt_irrefl _ h).elim
      | succ j => exact fun _ ↦ (mem_leftPoints.mp (hg j)).2
    | succ i =>
      cases j using Fin.cases with
      | zero => exact fun h ↦ (Fin.not_lt_zero _ h).elim
      | succ j =>
        intro h
        apply (angleKey_lt ac (mem_leftPoints.mp (hg i)).2 (mem_leftPoints.mp (hg j)).2).1
        rw [hkey, hkey]
        exact key.strictMono (Fin.succ_lt_succ_iff.mp h)

theorem normalAt_unique {S : Finset Point} {c a : Point} {r s : Fin 17 → Point}
    (gp : GeneralPosition S) (card : S.card = 34) (closed : ∀ p ∈ S, reflect c p ∈ S)
    (hr : NormalAt S c a r) (hs : NormalAt S c a s) : r = s := by
  classical
  have ha : a ∈ S := hr.first ▸ hr.mem 0
  have hc := center_not_mem gp (by omega) closed
  have ac : a ≠ c := fun e ↦ hc (e ▸ ha)
  let U := leftPoints S c a
  let keys := U.image (angleKey c a)
  have size : keys.card = 16 :=
    (Finset.card_image_of_injOn (key_injective gp hc closed ha)).trans (leftPoints_card gp card closed ha)
  have left {t : Fin 17 → Point} (ht : NormalAt S c a t) (i : Fin 16) : t i.succ ∈ U := by
    exact mem_leftPoints.mpr ⟨ht.mem _, ht.first ▸ ht.ordered 0 i.succ (Fin.succ_pos i)⟩
  have sorted {t : Fin 17 → Point} (ht : NormalAt S c a t) :
      (fun i : Fin 16 ↦ angleKey c a (t i.succ)) = keys.orderEmbOfFin size := by
    apply Finset.orderEmbOfFin_unique size
    · intro i
      exact Finset.mem_image_of_mem _ (left ht i)
    · intro i j ltij
      exact (angleKey_lt ac (mem_leftPoints.mp (left ht i)).2 (mem_leftPoints.mp (left ht j)).2).2
        (ht.ordered _ _ (Fin.succ_lt_succ_iff.mpr ltij))
  funext i
  cases i using Fin.cases with
  | zero => exact hr.first.trans hs.first.symm
  | succ i =>
    exact key_injective gp hc closed ha (left hr i) (left hs i)
      (congrFun ((sorted hr).trans (sorted hs).symm) i)

/-- The label `2i` denotes `r i`, and `2i + 1` denotes its antipode. -/
def labelledPoint (c : Point) (r : Fin 17 → Point) (k : Fin 34) : Point :=
  let pair := (@finProdFinEquiv 17 2).symm k
  if pair.2 = 0 then r pair.1 else reflect c (r pair.1)

@[simp] theorem labelledPoint_even (c : Point) (r : Fin 17 → Point) (i : Fin 17) :
    labelledPoint c r (finProdFinEquiv (i, (0 : Fin 2))) = r i := by simp [labelledPoint]

@[simp] theorem labelledPoint_odd (c : Point) (r : Fin 17 → Point) (i : Fin 17) :
    labelledPoint c r (finProdFinEquiv (i, (1 : Fin 2))) = reflect c (r i) := by simp [labelledPoint]

private theorem NormalAt.distinct_orient {S c a r} (h : NormalAt S c a r) {i j} (ne : i ≠ j) :
    orient c (r i) (r j) ≠ 0 := by
  rcases lt_or_gt_of_ne ne with ltij | ltji
  · exact (h.ordered _ _ ltij).ne'
  · rw [orient_swap]
    exact neg_ne_zero.mpr (h.ordered _ _ ltji).ne'

theorem NormalAt.labelled_mem {S c a r} (h : NormalAt S c a r)
    (closed : ∀ p ∈ S, reflect c p ∈ S) (k : Fin 34) : labelledPoint c r k ∈ S := by
  dsimp only [labelledPoint]
  split
  · exact h.mem _
  · exact closed _ (h.mem _)

/-- Every point of `S` occurs at exactly one of the encoder's 34 indices. -/
theorem NormalAt.bijective {S c a r} (h : NormalAt S c a r) (hc : c ∉ S)
    (card : S.card = 34) (closed : ∀ p ∈ S, reflect c p ∈ S) :
    Function.Bijective (fun k : Fin 34 ↦ (⟨labelledPoint c r k, h.labelled_mem closed k⟩ : S)) := by
  classical
  have inj : Function.Injective r := by
    intro i j eq
    by_contra ne
    exact h.distinct_orient ne (by rw [eq, orient_repeat])
  have cross (i j : Fin 17) : r i ≠ reflect c (r j) := by
    intro eq
    by_cases e : j = i
    · subst j
      exact hc ((reflect_eq_self_iff c _).mp eq.symm ▸ h.mem i)
    · exact h.distinct_orient e (by rw [eq, orient_center_antipode])
  apply (Fintype.bijective_iff_injective_and_card _).2
  refine ⟨?_, by simp [card]⟩
  intro x y eq
  have same := congrArg Subtype.val eq
  obtain ⟨⟨i,b⟩,rfl⟩ := (@finProdFinEquiv 17 2).surjective x
  obtain ⟨⟨j,d⟩,rfl⟩ := (@finProdFinEquiv 17 2).surjective y
  change labelledPoint c r _ = labelledPoint c r _ at same
  fin_cases b <;> fin_cases d <;> simp [labelledPoint] at same
  · rw [inj same]
  · exact (cross i j same).elim
  · exact (cross j i same.symm).elim
  · rw [inj (reflect_injective c same)]

/-- Some hull vertex can serve as index zero. Every such choice has a unique angular labelling. -/
theorem exists_hull_normal_form {S : Finset Point} {c : Point} (gp : GeneralPosition S)
    (card : S.card = 34) (closed : ∀ p ∈ S, reflect c p ∈ S) :
    ∃ a ∈ S, a ∉ convexHull ℝ ((S : Set Point) \ {a}) ∧ ∃! r, NormalAt S c a r := by
  classical
  have nonempty : (S : Set Point).Nonempty := Finset.coe_nonempty.mpr (Finset.card_pos.mp (by omega))
  obtain ⟨a, extreme⟩ := S.finite_toSet.isCompact_convexHull.extremePoints_nonempty
    (nonempty.mono (subset_convexHull ℝ _))
  have ha : a ∈ S := extremePoints_convexHull_subset extreme
  refine ⟨a, ha, ?_, ?_⟩
  · have far := ((convex_convexHull ℝ (S : Set Point)).mem_extremePoints_iff_mem_diff_convexHull_diff.mp extreme).2
    exact fun h ↦ far (convexHull_mono (Set.diff_subset_diff_left (subset_convexHull ℝ _)) h)
  · obtain ⟨r, hr⟩ := exists_normalAt gp card closed ha
    exact ⟨r, hr, fun s hs ↦ normalAt_unique gp card closed hs hr⟩

end ErdosSzekeres.HalfTurn
