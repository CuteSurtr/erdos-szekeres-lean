import ErdosSzekeres.Omission.ProjectiveTransfer
import ErdosSzekeres.Omission.BaekGeometry

/-!
# A hull edge and a generic linear change of coordinates

* `exists_hull_edge`: a finite set in general position with at least two points has two points `u ≠ v` such that every
  other point lies strictly to the right of the directed line `u v`.
* `tiltE`: the linear bijection `q ↦ (x', y')` with `y' = ⟨d, q⟩` and `x' = -det(d, q) + ε ⟨d, q⟩` (`d = v - u`); it
  multiplies orientations by `|d|² > 0`.
-/

namespace HT.Geo
open ErdosSzekeres

/-- Lexicographic order by the two coordinates. -/
def LexLt (u q : Point) : Prop := u 0 < q 0 ∨ (u 0 = q 0 ∧ u 1 < q 1)

theorem lexLt_or (u q : Point) (h : u ≠ q) : LexLt u q ∨ LexLt q u := by
  unfold LexLt
  rcases lt_trichotomy (u 0) (q 0) with h0 | h0 | h0
  · exact Or.inl (Or.inl h0)
  · rcases lt_trichotomy (u 1) (q 1) with h1 | h1 | h1
    · exact Or.inl (Or.inr ⟨h0, h1⟩)
    · exact absurd (by ext i; fin_cases i <;> assumption) h
    · exact Or.inr (Or.inr ⟨h0.symm, h1⟩)
  · exact Or.inr (Or.inl h0)

theorem lexLt_trans {u q r : Point} (h : LexLt u q) (h' : LexLt q r) : LexLt u r := by
  unfold LexLt at *
  rcases h with h | ⟨h, h1⟩ <;> rcases h' with h' | ⟨h', h1'⟩
  · exact Or.inl (h.trans h')
  · exact Or.inl (h' ▸ h)
  · exact Or.inl (h ▸ h')
  · exact Or.inr ⟨h.trans h', h1.trans h1'⟩

/-- The lexicographically smallest point of a nonempty finite set. -/
theorem exists_lexMin (S : Finset Point) (hS : S.Nonempty) : ∃ u ∈ S, ∀ q ∈ S, q ≠ u → LexLt u q := by
  classical
  induction hS using Finset.Nonempty.cons_induction with
  | singleton a => exact ⟨a, by simp, by intro q hq h; simp at hq; exact absurd hq h⟩
  | cons a s ha hs ih =>
    obtain ⟨u, hu, hmin⟩ := ih
    have hau : a ≠ u := fun h => ha (h ▸ hu)
    rcases lexLt_or a u hau with h | h
    · refine ⟨a, by simp, ?_⟩
      intro q hq hqa
      rw [Finset.mem_cons] at hq
      rcases hq with rfl | hq
      · exact absurd rfl hqa
      · by_cases hqu : q = u
        · exact hqu ▸ h
        · exact lexLt_trans h (hmin q hq hqu)
    · refine ⟨u, by simp [hu], ?_⟩
      intro q hq hqu
      rw [Finset.mem_cons] at hq
      rcases hq with rfl | hq
      · exact h
      · exact hmin q hq hqu

/-- In the half-plane of points after `u`, "clockwise of" is transitive through a middle point. -/
theorem orient_neg_of (u v a q : Point) (hv : LexLt u v) (ha : LexLt u a) (hq : LexLt u q)
    (h1 : 0 < orient u v a) (h2 : orient u v q < 0) (hne : orient u a q ≠ 0) : orient u a q < 0 := by
  have hv0 : 0 ≤ v 0 - u 0 := by rcases hv with h | ⟨h, -⟩ <;> linarith
  have ha0 : 0 ≤ a 0 - u 0 := by rcases ha with h | ⟨h, -⟩ <;> linarith
  have hq0 : 0 ≤ q 0 - u 0 := by rcases hq with h | ⟨h, -⟩ <;> linarith
  have hid : (v 0 - u 0) * orient u a q = (a 0 - u 0) * orient u v q - (q 0 - u 0) * orient u v a := by
    unfold orient; ring
  have hle : (v 0 - u 0) * orient u a q ≤ 0 := by
    rw [hid]
    have := mul_nonneg ha0 (neg_nonneg.2 h2.le)
    have := mul_nonneg hq0 h1.le
    linarith
  rcases hv0.lt_or_eq with hv0 | hv0
  · rcases lt_or_gt_of_ne hne with h | h
    · exact h
    · have := mul_pos hv0 h
      linarith
  · -- `v` is vertically above `u`: then `a` would lie to the left of `u`
    exfalso
    have hv1 : 0 < v 1 - u 1 := by
      rcases hv with h | ⟨-, h⟩ <;> linarith
    have h3 : orient u v a = -((v 1 - u 1) * (a 0 - u 0)) := by
      unfold orient; rw [← hv0]; ring
    have := mul_nonneg hv1.le ha0
    linarith

/-- The most counterclockwise point as seen from a lexicographic minimum. -/
theorem exists_first (u : Point) (A : Finset Point) (hA : A.Nonempty) (hlex : ∀ q ∈ A, LexLt u q)
    (hgp : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → orient u p q ≠ 0) :
    ∃ v ∈ A, ∀ q ∈ A, q ≠ v → orient u v q < 0 := by
  classical
  induction hA using Finset.Nonempty.cons_induction with
  | singleton a => exact ⟨a, by simp, by intro q hq h; simp at hq; exact absurd hq h⟩
  | cons a s ha hs ih =>
    obtain ⟨v, hv, hmin⟩ := ih (fun q hq => hlex q (by simp [hq]))
      (fun p hp q hq => hgp p (by simp [hp]) q (by simp [hq]))
    have hav : a ≠ v := fun h => ha (h ▸ hv)
    have hva := hgp v (by simp [hv]) a (by simp) hav.symm
    rcases lt_or_gt_of_ne hva with h | h
    · refine ⟨v, by simp [hv], ?_⟩
      intro q hq hqv
      rw [Finset.mem_cons] at hq
      rcases hq with rfl | hq
      · exact h
      · exact hmin q hq hqv
    · refine ⟨a, by simp, ?_⟩
      intro q hq hqa
      rw [Finset.mem_cons] at hq
      rcases hq with rfl | hq
      · exact absurd rfl hqa
      · by_cases hqv : q = v
        · subst hqv
          rw [orient_swap]
          linarith
        · exact orient_neg_of u v a q (hlex v (by simp [hv])) (hlex a (by simp)) (hlex q (by simp [hq])) h
            (hmin q hq hqv) (hgp a (by simp) q (by simp [hq]) (Ne.symm hqa))

/-- A hull edge: all other points lie strictly to the right of the directed line `u v`. -/
theorem exists_hull_edge (S : Finset Point) (hgp : GeneralPosition S) (hS : 2 ≤ S.card) :
    ∃ u ∈ S, ∃ v ∈ S, u ≠ v ∧ ∀ q ∈ S, q ≠ u → q ≠ v → orient u v q < 0 := by
  classical
  rw [generalPosition_iff_orient_ne_zero] at hgp
  obtain ⟨u, hu, hmin⟩ := exists_lexMin S (Finset.card_pos.1 (by omega))
  have hne : (S.erase u).Nonempty := by
    rw [← Finset.card_pos, Finset.card_erase_of_mem hu]; omega
  obtain ⟨v, hv, hvm⟩ := exists_first u (S.erase u) hne
    (fun q hq => hmin q (Finset.mem_of_mem_erase hq) (Finset.ne_of_mem_erase hq))
    (fun p hp q hq hpq => hgp u hu p (Finset.mem_of_mem_erase hp) q (Finset.mem_of_mem_erase hq)
      (Finset.ne_of_mem_erase hp).symm (Finset.ne_of_mem_erase hq).symm hpq)
  refine ⟨u, hu, v, Finset.mem_of_mem_erase hv, (Finset.ne_of_mem_erase hv).symm, ?_⟩
  intro q hq hqu hqv
  exact hvm q (Finset.mem_erase.2 ⟨hqu, hq⟩) hqv

/-- The linear change of coordinates. -/
noncomputable def tiltE (d : Point) (hd : d 0 ^ 2 + d 1 ^ 2 ≠ 0) (ε : ℝ) : Point ≃ₗ[ℝ] Point where
  toFun q := ![d 1 * q 0 - d 0 * q 1 + ε * (d 0 * q 0 + d 1 * q 1), d 0 * q 0 + d 1 * q 1]
  map_add' p q := by
    ext i; fin_cases i <;> simp <;> ring
  map_smul' r q := by
    ext i; fin_cases i <;> simp <;> ring
  invFun p := ![(d 0 * p 1 + d 1 * (p 0 - ε * p 1)) / (d 0 ^ 2 + d 1 ^ 2),
    (d 1 * p 1 - d 0 * (p 0 - ε * p 1)) / (d 0 ^ 2 + d 1 ^ 2)]
  left_inv q := by
    ext i; fin_cases i <;> simp <;> field_simp <;> ring
  right_inv p := by
    ext i; fin_cases i <;> simp <;> field_simp <;> ring

theorem tiltE_fst (d : Point) (hd) (ε : ℝ) (q : Point) :
    tiltE d hd ε q 0 = d 1 * q 0 - d 0 * q 1 + ε * (d 0 * q 0 + d 1 * q 1) := rfl

theorem tiltE_snd (d : Point) (hd) (ε : ℝ) (q : Point) : tiltE d hd ε q 1 = d 0 * q 0 + d 1 * q 1 := rfl

theorem orient_tiltE (d : Point) (hd) (ε : ℝ) (a b c : Point) :
    orient (tiltE d hd ε a) (tiltE d hd ε b) (tiltE d hd ε c) = (d 0 ^ 2 + d 1 ^ 2) * orient a b c := by
  unfold orient
  simp only [tiltE_fst, tiltE_snd]
  ring

end HT.Geo
