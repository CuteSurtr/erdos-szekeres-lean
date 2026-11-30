import ErdosSzekeres.OrientationGeometry
import Mathlib.Tactic.Positivity

/-! Geometry behind the centre and the antipodal pairs of the central-34 encoder. -/

namespace ErdosSzekeres.HalfTurn

/-- The half-turn about `c` sends `p` to `2c - p`. -/
def reflect (c p : Point) : Point := fun i ↦ 2 * c i - p i

@[simp] theorem reflect_reflect (c p : Point) : reflect c (reflect c p) = p := by
  funext i
  change 2 * c i - (2 * c i - p i) = p i
  ring

@[simp] theorem reflect_center (c : Point) : reflect c c = c := by
  funext i
  change 2 * c i - c i = c i
  ring

theorem reflect_injective (c : Point) : Function.Injective (reflect c) :=
  fun _ _ h ↦ by simpa only [reflect_reflect] using congrArg (reflect c) h

theorem reflect_eq_self_iff (c p : Point) : reflect c p = p ↔ p = c := by
  constructor
  · intro h
    funext i
    have hi : 2 * c i - p i = p i := congrFun h i
    linarith
  · rintro rfl
    exact reflect_center _

@[simp] theorem orient_reflected (c p q r : Point) :
    orient (reflect c p) (reflect c q) (reflect c r) = orient p q r := by
  simp only [reflect, orient]
  ring

@[simp] theorem orient_center_reflect_right (c p q : Point) :
    orient c p (reflect c q) = -orient c p q := by
  simp only [reflect, orient]
  ring

theorem orient_antipode_double (c p q : Point) :
    orient (reflect c p) p q = 2 * orient c p q := by
  simp only [reflect, orient]
  ring

@[simp] theorem orient_repeat (c p : Point) : orient c p p = 0 := by
  unfold orient
  ring

@[simp] theorem orient_center_antipode (c p : Point) : orient c p (reflect c p) = 0 := by
  simp

/-- A centrally symmetric set in general position with at least two points omits the centre. -/
theorem center_not_mem {S : Finset Point} {c : Point} (gp : GeneralPosition S)
    (card : 2 ≤ S.card) (closed : ∀ p ∈ S, reflect c p ∈ S) : c ∉ S := by
  classical
  intro hc
  obtain ⟨p, hp, hpc⟩ := Finset.exists_mem_ne (by omega : 1 < S.card) c
  have hfixed : reflect c p ≠ p := fun h ↦ hpc ((reflect_eq_self_iff c p).mp h)
  have hcenter : reflect c p ≠ c := fun h ↦ hpc (reflect_injective c (h.trans (reflect_center c).symm))
  exact (generalPosition_iff_orient_ne_zero S).mp gp c hc p hp (reflect c p) (closed p hp)
    hpc.symm hcenter.symm hfixed.symm (orient_center_antipode c p)

/-- Among two distinct points, precisely the antipodal pairs are collinear with the centre. -/
theorem center_zero_iff {S : Finset Point} {c p q : Point} (gp : GeneralPosition S)
    (hc : c ∉ S) (closed : ∀ x ∈ S, reflect c x ∈ S)
    (hp : p ∈ S) (hq : q ∈ S) (pq : p ≠ q) :
    orient c p q = 0 ↔ q = reflect c p := by
  constructor
  · intro hz
    by_contra hq'
    have fixed : reflect c p ≠ p := fun h ↦ hc ((reflect_eq_self_iff c p).mp h ▸ hp)
    have hn := (generalPosition_iff_orient_ne_zero S).mp gp (reflect c p) (closed p hp)
      p hp q hq fixed (Ne.symm hq') pq
    exact hn (by rw [orient_antipode_double, hz, mul_zero])
  · rintro rfl
    exact orient_center_antipode c p

/-- Representatives of pairs off the line `c a`, chosen on its positive side. -/
noncomputable def leftPoints (S : Finset Point) (c a : Point) : Finset Point :=
  S.filter fun p ↦ 0 < orient c a p

@[simp] theorem mem_leftPoints {S : Finset Point} {c a p : Point} :
    p ∈ leftPoints S c a ↔ p ∈ S ∧ 0 < orient c a p := Finset.mem_filter

/-- The anchor together with the points on its left contains exactly one member of each pair. -/
theorem representatives_partition {S : Finset Point} {c a : Point} (gp : GeneralPosition S)
    (hc : c ∉ S) (closed : ∀ p ∈ S, reflect c p ∈ S) (ha : a ∈ S) :
    let R := insert a (leftPoints S c a)
    Disjoint R (R.image (reflect c)) ∧ R ∪ R.image (reflect c) = S := by
  classical
  let R := insert a (leftPoints S c a)
  have inS {x : Point} (hx : x ∈ R) : x ∈ S := by
    rcases Finset.mem_insert.mp hx with rfl | h
    · exact ha
    · exact (mem_leftPoints.mp h).1
  have nonneg {x : Point} (hx : x ∈ R) : 0 ≤ orient c a x := by
    rcases Finset.mem_insert.mp hx with rfl | h
    · simp
    · exact (mem_leftPoints.mp h).2.le
  constructor
  · apply Finset.disjoint_left.mpr
    intro x hx hh
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hh
    rcases Finset.mem_insert.mp hy with rfl | h
    · rcases Finset.mem_insert.mp hx with fixed | left
      · exact hc ((reflect_eq_self_iff c y).mp fixed ▸ ha)
      · simpa using (mem_leftPoints.mp left).2
    · have neg : orient c a (reflect c y) < 0 := by
        rw [orient_center_reflect_right]
        exact neg_lt_zero.mpr (mem_leftPoints.mp h).2
      exact (not_lt_of_ge (nonneg hx)) neg
  · ext x
    constructor
    · intro hx
      rcases Finset.mem_union.mp hx with here | there
      · exact inS here
      · obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp there
        exact closed y (inS hy)
    · intro hx
      by_cases hxa : x = a
      · exact Finset.mem_union_left _ (Finset.mem_insert.mpr (Or.inl hxa))
      rcases lt_trichotomy (orient c a x) 0 with neg | zero | pos
      · have hy : reflect c x ∈ leftPoints S c a := mem_leftPoints.mpr
          ⟨closed x hx, by simpa only [orient_center_reflect_right, neg_pos] using neg⟩
        exact Finset.mem_union_right _ (Finset.mem_image.mpr
          ⟨reflect c x, Finset.mem_insert_of_mem hy, reflect_reflect c x⟩)
      · have eq := (center_zero_iff gp hc closed ha hx (Ne.symm hxa)).mp zero
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨a, Finset.mem_insert_self .., eq.symm⟩)
      · exact Finset.mem_union_left _ (Finset.mem_insert_of_mem (mem_leftPoints.mpr ⟨hx, pos⟩))

theorem leftPoints_card {S : Finset Point} {c a : Point} (gp : GeneralPosition S)
    (card : S.card = 34) (closed : ∀ p ∈ S, reflect c p ∈ S) (ha : a ∈ S) :
    (leftPoints S c a).card = 16 := by
  classical
  have hc := center_not_mem gp (by omega) closed
  obtain ⟨disj, part⟩ := representatives_partition gp hc closed ha
  have count := congrArg Finset.card part
  rw [Finset.card_union_of_disjoint disj,
      Finset.card_image_of_injective _ (reflect_injective c),
      Finset.card_insert_of_notMem (by simp : a ∉ leftPoints S c a), card] at count
  omega

end ErdosSzekeres.HalfTurn
