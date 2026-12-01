import OrbitNAE.LabelForm

/-!
# Three stored models are not realizable

Three stored combinatorial models of the threefold encoding, one with 27 and two with 30 points, contain a phase with three
equal signs. The theorems below say that no points in general position with the symmetry of the labels have these three signs,
so the stored sign tables do not come from point sets. That the tables contain the three signs is checked by
`tools/check_models.py`, not here.
-/

namespace OrbitNAE

open ErdosSzekeres (orient)

/-- `P 0, …, P (3m-1)` are in general position and their orientation signs are invariant under the rotation
`x ↦ (x - m) mod 3m` of the labels. -/
def LabelSymmetric (m : ℕ) (P : ℕ → Point) : Prop :=
  (∀ x y z, x < 3 * m → y < 3 * m → z < 3 * m → x ≠ y → x ≠ z → y ≠ z → orient (P x) (P y) (P z) ≠ 0) ∧
  ∀ x y z, x < 3 * m → y < 3 * m → z < 3 * m →
    SignType.sign (orient (P ((x + 2 * m) % (3 * m))) (P ((y + 2 * m) % (3 * m))) (P ((z + 2 * m) % (3 * m)))) =
      SignType.sign (orient (P x) (P y) (P z))

/-- Every phase contains both signs, in terms of labels. -/
theorem phase_labels {m : ℕ} [NeZero m] (P : ℕ → Point) (hP : LabelSymmetric m P) {a b c : ℕ}
    (hab : a < b) (hbc : b < c) (hc : c < m) (s : ℕ) :
    (∃ j, j < 3 ∧ 0 < orient (P a) (P (label m b j)) (P (label m c ((s + (3 - j)) % 3)))) ∧
      ∃ j, j < 3 ∧ orient (P a) (P (label m b j)) (P (label m c ((s + (3 - j)) % 3))) < 0 := by
  obtain ⟨hgp, hinv⟩ := hP
  have hgp' : GenPos (ofLabels m P) := fun x y z hxy hxz hyz =>
    hgp _ _ _ (label_lt x.1.2 x.2) (label_lt y.1.2 y.2) (label_lt z.1.2 z.2)
      (fun h => hxy (label_injective h)) (fun h => hxz (label_injective h))
      (fun h => hyz (label_injective h))
  have hinv' : ShiftInvariant (ofLabels m P) := by
    intro a b c i j k
    unfold ofLabels
    rw [label_succ a.2, label_succ b.2, label_succ c.2, rot_eq_mod (label_lt a.2 i), rot_eq_mod (label_lt b.2 j),
      rot_eq_mod (label_lt c.2 k)]
    exact hinv _ _ _ (label_lt a.2 i) (label_lt b.2 j) (label_lt c.2 k)
  have hval : ∀ j : ZMod 3, ((s : ZMod 3) - j).val = (s + (3 - j.val)) % 3 := by
    intro j
    have hj := ZMod.val_lt j
    have e : (s : ZMod 3) - j = ((s + (3 - j.val) : ℕ) : ZMod 3) := by
      rw [Nat.cast_add, Nat.cast_sub (le_of_lt hj), ZMod.natCast_zmod_val]
      have key : ∀ u v : ZMod 3, u - v = u + (((3 : ℕ) : ZMod 3) - v) := by decide
      exact key _ _
    rw [e, ZMod.val_natCast]
  let a' : Fin m := ⟨a, by omega⟩
  let b' : Fin m := ⟨b, by omega⟩
  let c' : Fin m := ⟨c, hc⟩
  have nab : a' ≠ b' := fun h => by have h' : a = b := congrArg Fin.val h; omega
  have nac : a' ≠ c' := fun h => by have h' : a = c := congrArg Fin.val h; omega
  have nbc : b' ≠ c' := fun h => by have h' : b = c := congrArg Fin.val h; omega
  have ha : ofLabels m P a' 0 = P a := by
    show P (label m a 0) = P a
    rw [label_zero (by omega)]
  obtain ⟨⟨j, hj⟩, j', hj'⟩ := both_signs (ofLabels m P) hgp' hinv' nab nac nbc 0 (s : ZMod 3)
  rw [ha] at hj hj'
  refine ⟨⟨j.val, ZMod.val_lt j, ?_⟩, j'.val, ZMod.val_lt j', ?_⟩
  · rw [← hval j]; exact hj
  · rw [← hval j']; exact hj'

/-- The stored model with 27 points (`model_m9_k7.json`): its three signs of the orbits 0, 1, 2 and phase 0 are positive. -/
theorem model_m9_not_realizable (P : ℕ → Point) (hP : LabelSymmetric 9 P) :
    ¬ (0 < orient (P 0) (P 1) (P 2) ∧ 0 < orient (P 0) (P 19) (P 11) ∧ 0 < orient (P 0) (P 10) (P 20)) := by
  rintro ⟨h0, h1, h2⟩
  obtain ⟨-, j, hj, hneg⟩ := phase_labels P hP (by norm_num : 0 < 1) (by norm_num : 1 < 2) (by norm_num) 0
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hj' with rfl | rfl | rfl
  · exact absurd h0 (not_lt.2 (le_of_lt hneg))
  · exact absurd h1 (not_lt.2 (le_of_lt hneg))
  · exact absurd h2 (not_lt.2 (le_of_lt hneg))

/-- The first stored model with 30 points (`model_m10_k7.json`): its three signs of the orbits 0, 5, 9 and phase 1 are
positive. -/
theorem model_m10_not_realizable (P : ℕ → Point) (hP : LabelSymmetric 10 P) :
    ¬ (0 < orient (P 0) (P 5) (P 29) ∧ 0 < orient (P 0) (P 25) (P 9) ∧ 0 < orient (P 0) (P 15) (P 19)) := by
  rintro ⟨h0, h1, h2⟩
  obtain ⟨-, j, hj, hneg⟩ := phase_labels P hP (by norm_num : 0 < 5) (by norm_num : 5 < 9) (by norm_num) 1
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hj' with rfl | rfl | rfl
  · exact absurd h0 (not_lt.2 (le_of_lt hneg))
  · exact absurd h1 (not_lt.2 (le_of_lt hneg))
  · exact absurd h2 (not_lt.2 (le_of_lt hneg))

/-- The second stored model with 30 points (`model_m10_k7_conv.json`): its three signs of the orbits 1, 3, 5 and phase 0 are
negative. -/
theorem model_m10_conv_not_realizable (P : ℕ → Point) (hP : LabelSymmetric 10 P) :
    ¬ (orient (P 1) (P 3) (P 5) < 0 ∧ orient (P 1) (P 23) (P 15) < 0 ∧ orient (P 1) (P 13) (P 25) < 0) := by
  rintro ⟨h0, h1, h2⟩
  obtain ⟨⟨j, hj, hpos⟩, -⟩ := phase_labels P hP (by norm_num : 1 < 3) (by norm_num : 3 < 5) (by norm_num) 0
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hj' with rfl | rfl | rfl
  · exact absurd h0 (not_lt.2 (le_of_lt hpos))
  · exact absurd h1 (not_lt.2 (le_of_lt hpos))
  · exact absurd h2 (not_lt.2 (le_of_lt hpos))

end OrbitNAE
