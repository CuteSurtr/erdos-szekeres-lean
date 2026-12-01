import OrbitNAE.Main

/-!
# The theorem in terms of the labels of the encoder

`P x`, `x < 3m`, are points in general position whose orientation signs do not change under the rotation of the labels
`rot m` (`x ↦ (x - m) mod 3m`). Every assignment that gives each literal `ccw m x y z` the meaning "the points `P x, P y, P z`
are counterclockwise" satisfies every clause.
-/

namespace OrbitNAE

open ErdosSzekeres (orient)

theorem label_succ {m a : ℕ} (ha : a < m) (i : ZMod 3) :
    label m a (i + 1).val = rot m (label m a i.val) := by
  rcases zmod3_cases i with rfl | rfl | rfl
  · show label m a 1 = rot m (label m a 0)
    rw [label_zero ha, label_one ha]
    unfold rot
    rw [if_pos ha]
    omega
  · show label m a 2 = rot m (label m a 1)
    rw [label_one ha, label_two ha]
    unfold rot
    rw [if_neg (by omega)]
    omega
  · show label m a 0 = rot m (label m a 2)
    rw [label_zero ha, label_two ha]
    unfold rot
    rw [if_neg (by omega)]
    omega

/-- The family of a labelled point set. -/
def ofLabels (m : ℕ) (P : ℕ → Point) (a : Fin m) (i : ZMod 3) : Point := P (label m a i.val)

/-- The point with label `x` of the family is `P x`. -/
theorem pt_ofLabels {m : ℕ} [NeZero m] (P : ℕ → Point) {x : ℕ} (hx : x < 3 * m) :
    pt (ofLabels m P) x = P x := by
  obtain ⟨b, w, rfl⟩ := label_form (m := m) x
  have hb := b.2
  have hw : w < 3 := by
    have h : m * w < m * 3 := by omega
    exact Nat.lt_of_mul_lt_mul_left h
  have hw' : w = 0 ∨ w = 1 ∨ w = 2 := by omega
  rw [pt_eq]
  unfold ofLabels
  rcases hw' with rfl | rfl | rfl
  · have e : (-((0 : ℕ) : ZMod 3)).val = 0 := by decide
    rw [e, label_zero hb, Nat.mul_zero, Nat.add_zero]
  · have e : (-((1 : ℕ) : ZMod 3)).val = 2 := by decide
    rw [e, label_two hb]
  · have e : (-((2 : ℕ) : ZMod 3)).val = 1 := by decide
    rw [e, label_one hb]

theorem label_lt {m a : ℕ} (ha : a < m) (i : ZMod 3) : label m a i.val < 3 * m :=
  (label_spec ha (ZMod.val_lt i)).1

theorem label_injective {m : ℕ} {u v : Fin m × ZMod 3}
    (h : label m u.1 u.2.val = label m v.1 v.2.val) : u = v := by
  obtain ⟨a, i⟩ := u
  obtain ⟨b, j⟩ := v
  have ha := a.2
  have hb := b.2
  have v0 : (0 : ZMod 3).val = 0 := rfl
  have v1 : (1 : ZMod 3).val = 1 := rfl
  have v2 : (2 : ZMod 3).val = 2 := rfl
  have h' : label m (a : ℕ) i.val = label m (b : ℕ) j.val := h
  clear h
  rcases zmod3_cases i with rfl | rfl | rfl <;> rcases zmod3_cases j with rfl | rfl | rfl <;>
    simp only [v0, v1, v2, label_zero ha, label_one ha, label_two ha, label_zero hb, label_one hb,
      label_two hb] at h' <;>
    first
    | (exfalso; omega)
    | (have hab : a = b := Fin.ext (by omega)
       rw [hab])

/-- **The clauses in terms of labels**, for every `m ≥ 1`. -/
theorem clauses_true_labels {m : ℕ} [NeZero m] (P : ℕ → Point)
    (hgp : ∀ x y z, x < 3 * m → y < 3 * m → z < 3 * m → x ≠ y → x ≠ z → y ≠ z →
      orient (P x) (P y) (P z) ≠ 0)
    (hinv : ∀ x y z, x < 3 * m → y < 3 * m → z < 3 * m →
      SignType.sign (orient (P (rot m x)) (P (rot m y)) (P (rot m z))) =
        SignType.sign (orient (P x) (P y) (P z)))
    (val : ℕ → Prop)
    (hval : ∀ x y z, x < 3 * m → y < 3 * m → z < 3 * m → x ≠ y → x ≠ z → y ≠ z →
      (LitTrue val (ccw m x y z) ↔ 0 < orient (P x) (P y) (P z))) :
    ∀ cl ∈ clauses m, ∃ l ∈ cl, LitTrue val l := by
  have hgp' : GenPos (ofLabels m P) := fun x y z hxy hxz hyz =>
    hgp _ _ _ (label_lt x.1.2 x.2) (label_lt y.1.2 y.2) (label_lt z.1.2 z.2)
      (fun h => hxy (label_injective h)) (fun h => hxz (label_injective h))
      (fun h => hyz (label_injective h))
  have hinv' : ShiftInvariant (ofLabels m P) := by
    intro a b c i j k
    unfold ofLabels
    rw [label_succ a.2, label_succ b.2, label_succ c.2]
    exact hinv _ _ _ (label_lt a.2 i) (label_lt b.2 j) (label_lt c.2 k)
  refine clauses_true hgp' hinv' val fun x y z hx hy hz hxy hxz hyz => ?_
  rw [pt_ofLabels P hx, pt_ofLabels P hy, pt_ofLabels P hz]
  exact hval x y z hx hy hz hxy hxz hyz

/-- **33 labelled points.** The 990 clauses of the file, for points with the labels `0, …, 32` and the rotation
`x ↦ (x - 11) mod 33`. -/
theorem eleven_labels (P : ℕ → Point)
    (hgp : ∀ x y z, x < 33 → y < 33 → z < 33 → x ≠ y → x ≠ z → y ≠ z → orient (P x) (P y) (P z) ≠ 0)
    (hinv : ∀ x y z, x < 33 → y < 33 → z < 33 →
      SignType.sign (orient (P ((x + 22) % 33)) (P ((y + 22) % 33)) (P ((z + 22) % 33))) =
        SignType.sign (orient (P x) (P y) (P z)))
    (val : ℕ → Prop)
    (hval : ∀ x y z, x < 33 → y < 33 → z < 33 → x ≠ y → x ≠ z → y ≠ z →
      (LitTrue val (ccw 11 x y z) ↔ 0 < orient (P x) (P y) (P z))) :
    dimacs (clauses 11) = clauseFile ∧ ∀ cl ∈ clauses 11, ∃ l ∈ cl, LitTrue val l := by
  refine ⟨clause_file, clauses_true_labels (m := 11) P hgp (fun x y z hx hy hz => ?_) val hval⟩
  rw [rot_eq_mod hx, rot_eq_mod hy, rot_eq_mod hz]
  exact hinv x y z hx hy hz

end OrbitNAE
