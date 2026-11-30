import SixfoldGeometryModel

namespace HistoricalSixfoldAngles

open ErdosSzekeres ErdosSzekeres.SixfoldEncoding HistoricalSixfoldBackward HistoricalSixfoldOrbits

abbrev Slot := Fin 3

noncomputable def earlier (v : Slot → ℝ) (i : Slot) : Finset Slot :=
  Finset.univ.filter (fun j => v j < v i)

private theorem earlier_self (v : Slot → ℝ) (i : Slot) : i ∉ earlier v i := by simp [earlier]

/-- Each rank counts the strictly earlier phases among this triple, so equal phases have equal ranks. -/
noncomputable def rank (v : Slot → ℝ) (i : Slot) : Slot :=
  ⟨(earlier v i).card, by
    have sub : earlier v i ⊂ Finset.univ := by
      refine ⟨Finset.subset_univ _, ?_⟩
      intro h
      exact earlier_self v i (h (Finset.mem_univ i))
    simpa using Finset.card_lt_card sub⟩

private theorem earlier_subset {v : Slot → ℝ} {i j : Slot} (le : v i ≤ v j) :
    earlier v i ⊆ earlier v j := by
  intro k hk
  simpa [earlier] using (show v k < v j from lt_of_lt_of_le (by simpa [earlier] using hk) le)

theorem rank_lt_iff (v : Slot → ℝ) (i j : Slot) : rank v i < rank v j ↔ v i < v j := by
  constructor
  · intro h
    by_contra! rev
    exact (not_lt_of_ge (Finset.card_le_card (earlier_subset rev))) h
  · intro h
    change (earlier v i).card < (earlier v j).card
    apply Finset.card_lt_card
    refine ⟨earlier_subset h.le, ?_⟩
    intro backwards
    exact earlier_self v i (backwards (by simpa [earlier] using h))

theorem rank_eq_iff (v : Slot → ℝ) (i j : Slot) : rank v i = rank v j ↔ v i = v j := by
  simp only [le_antisymm_iff, ← not_lt, rank_lt_iff]

structure Ray where
  slot : Slot
  wrap : Bool
  deriving DecidableEq

def ringAt (labels : Slot → Vertex) (i : Slot) : Nat := (labels i).val / 6
def sectorAt (labels : Slot → Vertex) (r : Ray) : ℤ :=
  ((labels r.slot).val % 6 : Nat) + (if r.wrap then (6 : ℤ) else 0)

noncomputable def phases (c : Configuration) (labels : Slot → Vertex) (i : Slot) := c.phase (ringAt labels i)
noncomputable def angle (c : Configuration) (labels : Slot → Vertex) (r : Ray) : ℝ :=
  sectorAngle (phases c labels r.slot) (sectorAt labels r)

theorem point_at_lift (c : Configuration) (labels : Slot → Vertex) (r : Ray) :
    polar c.centre (c.radius (ringAt labels r.slot)) (angle c labels r) = c.vertex (labels r.slot) := by
  obtain ⟨i, wrap⟩ := r
  have base : polar c.centre (c.radius (ringAt labels i))
      (sectorAngle (phases c labels i) (Int.ofNat ((labels i).val % 6))) = c.vertex (labels i) := by
    unfold sectorAngle phases ringAt Configuration.vertex point hexVertex
    exact congrArg (fun s : ℝ => polar c.centre (c.radius ((labels i).val / 6))
      (c.phase ((labels i).val / 6) + s * (Real.pi / 3))) (Int.cast_natCast _)
  cases wrap
  · simpa only [angle, sectorAt, Bool.false_eq_true, if_false, add_zero] using base
  · simp only [angle, sectorAt, if_true, angle_next_turn, polar_next_turn]
    exact base

/-- Moving the right ray by three sectors compares an angle with its antipode.
Both this comparison and ordinary angular order use only integer sectors and the ranks. -/
def before (labels : Slot → Vertex) (orders : Slot → Slot) (a b : Ray) (offset : ℤ) : Prop :=
  sectorAt labels a < sectorAt labels b + offset ∨
    (sectorAt labels a = sectorAt labels b + offset ∧ orders a.slot < orders b.slot)

instance (labels : Slot → Vertex) (orders : Slot → Slot) (a b : Ray) (offset : ℤ) :
    Decidable (before labels orders a b offset) := inferInstanceAs (Decidable (_ ∨ _))

theorem before_iff (c : Configuration) (labels : Slot → Vertex)
    (bounds : ∀ i, 0 ≤ phases c labels i ∧ phases c labels i < Real.pi / 3)
    (a b : Ray) (offset : ℤ) :
    before labels (rank (phases c labels)) a b offset ↔
      angle c labels a < sectorAngle (phases c labels b.slot) (sectorAt labels b + offset) := by
  unfold angle
  rw [sector_angle_lt_iff (bounds a.slot) (bounds b.slot)]
  simp only [before, rank_lt_iff]

private theorem angular_order (c : Configuration) (labels : Slot → Vertex)
    (bounds : ∀ i, 0 ≤ phases c labels i ∧ phases c labels i < Real.pi / 3)
    (a b : Ray) (h : before labels (rank (phases c labels)) a b 0) :
    angle c labels a < angle c labels b := by
  simpa [angle] using (before_iff c labels bounds a b 0).mp h

private theorem angular_half (c : Configuration) (labels : Slot → Vertex)
    (bounds : ∀ i, 0 ≤ phases c labels i ∧ phases c labels i < Real.pi / 3)
    (a b : Ray) (h : before labels (rank (phases c labels)) a b 3) :
    angle c labels a < angle c labels b + Real.pi := by
  simpa only [angle_antipode, angle] using (before_iff c labels bounds a b 3).mp h

private theorem angular_far (c : Configuration) (labels : Slot → Vertex)
    (bounds : ∀ i, 0 ≤ phases c labels i ∧ phases c labels i < Real.pi / 3)
    (a b : Ray) (h : before labels (rank (phases c labels)) a b (-3)) :
    angle c labels a + Real.pi < angle c labels b := by
  have compare := (before_iff c labels bounds a b (-3)).mp h
  have shift : sectorAngle (phases c labels b.slot) (sectorAt labels b + -3) + Real.pi = angle c labels b := by
    rw [← angle_antipode]
    simp [angle]
  linarith

def surrounding (labels : Slot → Vertex) (orders : Slot → Slot) (a b d : Ray) : Prop :=
  before labels orders a b 0 ∧ before labels orders b d 0 ∧ before labels orders b a 3 ∧
    before labels orders d b 3 ∧ before labels orders a d (-3)

def outerMiddle (labels : Slot → Vertex) (orders : Slot → Slot) (a b d : Ray) : Prop :=
  before labels orders a b 0 ∧ before labels orders b d 0 ∧ before labels orders d a 3 ∧
    ringAt labels b.slot ≤ ringAt labels a.slot ∧ ringAt labels b.slot ≤ ringAt labels d.slot

instance (labels : Slot → Vertex) (orders : Slot → Slot) (a b d : Ray) :
    Decidable (surrounding labels orders a b d) := inferInstanceAs (Decidable (_ ∧ _))

instance (labels : Slot → Vertex) (orders : Slot → Slot) (a b d : Ray) :
    Decidable (outerMiddle labels orders a b d) := inferInstanceAs (Decidable (_ ∧ _))

private theorem radii_by_ring (c : Configuration) (a b : Vertex) (h : a.val / 6 ≤ b.val / 6) :
    c.radius (b.val / 6) ≤ c.radius (a.val / 6) := by
  rcases h.eq_or_lt with eq | lt
  · rw [eq]
  · apply c.nested
    change a.val ≤ b.val
    omega

theorem positive_of_circle_order (c : Configuration) (labels : Slot → Vertex)
    (bounds : ∀ i, 0 ≤ phases c labels i ∧ phases c labels i < Real.pi / 3) (a b d : Ray)
    (ok : surrounding labels (rank (phases c labels)) a b d ∨ outerMiddle labels (rank (phases c labels)) a b d) :
    c.left (labels a.slot) (labels b.slot) (labels d.slot) := by
  unfold Configuration.left
  rw [← point_at_lift c labels a, ← point_at_lift c labels b, ← point_at_lift c labels d]
  rcases ok with ⟨ab, bd, near₁, near₂, far⟩ | ⟨ab, bd, near, outer₁, outer₂⟩
  · apply polar_surrounding (c.positive _) (c.positive _) (c.positive _)
    · exact sub_pos.mpr (angular_order c labels bounds _ _ ab)
    · linarith only [angular_half c labels bounds _ _ near₁]
    · exact sub_pos.mpr (angular_order c labels bounds _ _ bd)
    · linarith only [angular_half c labels bounds _ _ near₂]
    · linarith only [angular_far c labels bounds _ _ far]
  · apply polar_outer_middle (c.positive _) (c.positive _) (radii_by_ring c _ _ outer₁)
      (radii_by_ring c _ _ outer₂) (angular_order c labels bounds _ _ ab) (angular_order c labels bounds _ _ bd)
    linarith only [angular_half c labels bounds _ _ near]

end HistoricalSixfoldAngles
