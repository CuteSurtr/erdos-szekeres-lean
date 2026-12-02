import Split.Std
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Tactic.FieldSimp

/-!
# Splits seen from a point or a direction (RESULTS row C9)

`Far`: a point of the plane or a direction (a point at infinity). `ZSplit`, `ZCap`, `ZCup` as in `ES7SPLIT` §1.
-/

namespace Split

open ErdosSzekeres

/-- A point of the plane or a direction. -/
inductive Far where
  | pt (z : Point)
  | dir (d : Point)

/-- The orientation of `a`, `b` and the far point. -/
def Far.orientH : Far → Point → Point → ℝ
  | .pt z, a, b => orient a b z
  | .dir d, a, b => (b 0 - a 0) * d 1 - (b 1 - a 1) * d 0

/-- The far point lies outside the set: a point that is not in the convex hull, or a nonzero direction. -/
def Far.Outside : Far → Finset Point → Prop
  | .pt z, S => z ∉ convexHull ℝ (S : Set Point)
  | .dir d, _ => d ≠ 0

/-- `A` and `B` are the upper and the lower part of a split of `S`, seen from `z`: every point of `B` lies strictly on `z`'s side of every line
through two points of `A`, and every point of `A` lies strictly on the side that does not contain `z` of every line through two points of `B`. -/
structure ZSplit (z : Far) (S A B : Finset Point) : Prop where
  union : A ∪ B = S
  disj : Disjoint A B
  s1 : ∀ a ∈ A, ∀ a' ∈ A, a ≠ a' → ∀ b ∈ B, 0 < orient a a' b * z.orientH a a'
  s2 : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → ∀ a ∈ A, orient b b' a * z.orientH b b' < 0

/-- `z`-cap: a point between two others in the order seen from `z` (`p` before `q`: `z.orientH p q < 0`) lies on the side of their chord that does
not contain `z`. -/
def ZCap (z : Far) (X : Finset Point) : Prop :=
  ∀ p ∈ X, ∀ q ∈ X, ∀ r ∈ X, z.orientH p q < 0 → z.orientH q r < 0 → orient p r q * z.orientH p r < 0

/-- `z`-cup: such a point lies on `z`'s side of the chord. -/
def ZCup (z : Far) (X : Finset Point) : Prop :=
  ∀ p ∈ X, ∀ q ∈ X, ∀ r ∈ X, z.orientH p q < 0 → z.orientH q r < 0 → 0 < orient p r q * z.orientH p r

/-! ## The standard frame of a far point -/

theorem frame_orient {n0 n1 A0 A1 B0 B1 C0 C1 wa wb wc : ℝ} (ha : wa = n0 * A0 + n1 * A1) (hb : wb = n0 * B0 + n1 * B1)
    (hc : wc = n0 * C0 + n1 * C1) (ha0 : wa ≠ 0) (hb0 : wb ≠ 0) (hc0 : wc ≠ 0) :
    ((n1 * B0 - n0 * B1) / wb - (n1 * A0 - n0 * A1) / wa) * (-1 / wc - -1 / wa) -
      (-1 / wb - -1 / wa) * ((n1 * C0 - n0 * C1) / wc - (n1 * A0 - n0 * A1) / wa) =
    (n0 ^ 2 + n1 ^ 2) / (wa * wb * wc) * ((B0 - A0) * (C1 - A1) - (B1 - A1) * (C0 - A0)) := by
  have key : ((n1 * B0 - n0 * B1) * wa - (n1 * A0 - n0 * A1) * wb) * (wc - wa) - (wb - wa) * ((n1 * C0 - n0 * C1) * wa - (n1 * A0 - n0 * A1) * wc) =
      wa * ((n0 ^ 2 + n1 ^ 2) * ((B0 - A0) * (C1 - A1) - (B1 - A1) * (C0 - A0))) := by
    subst ha hb hc; ring
  have e1 : (n1 * B0 - n0 * B1) / wb - (n1 * A0 - n0 * A1) / wa = ((n1 * B0 - n0 * B1) * wa - (n1 * A0 - n0 * A1) * wb) / (wa * wb) := by
    field_simp
  have e2 : (n1 * C0 - n0 * C1) / wc - (n1 * A0 - n0 * A1) / wa = ((n1 * C0 - n0 * C1) * wa - (n1 * A0 - n0 * A1) * wc) / (wa * wc) := by
    field_simp
  have e3 : -1 / wc - -1 / wa = (wc - wa) / (wa * wc) := by field_simp; ring
  have e4 : -1 / wb - -1 / wa = (wb - wa) / (wa * wb) := by field_simp; ring
  rw [e1, e2, e3, e4, div_mul_div_comm, div_mul_div_comm, ← sub_div, key]
  field_simp

theorem frame_x {n0 n1 A0 A1 B0 B1 wa wb : ℝ} (ha : wa = n0 * A0 + n1 * A1) (hb : wb = n0 * B0 + n1 * B1) (ha0 : wa ≠ 0) (hb0 : wb ≠ 0) :
    (n1 * B0 - n0 * B1) / wb - (n1 * A0 - n0 * A1) / wa = (n0 ^ 2 + n1 ^ 2) / (wa * wb) * (B0 * A1 - B1 * A0) := by
  have e1 : (n1 * B0 - n0 * B1) / wb - (n1 * A0 - n0 * A1) / wa = ((n1 * B0 - n0 * B1) * wa - (n1 * A0 - n0 * A1) * wb) / (wa * wb) := by
    field_simp
  rw [e1, div_mul_eq_mul_div]
  congr 1
  subst ha hb; ring

/-- **Lemma 0.** A map that keeps all orientation signs and turns the order seen from `z` into the `x`-order. -/
theorem exists_frame {z : Far} {S : Finset Point} (hz : z.Outside S) :
    ∃ f : Point → Point, Set.InjOn f S ∧
      (∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, SignType.sign (orient (f a) (f b) (f c)) = SignType.sign (orient a b c)) ∧
      ∀ p ∈ S, ∀ q ∈ S, SignType.sign (f q 0 - f p 0) = -SignType.sign (z.orientH p q) := by
  classical
  cases z with
  | dir d =>
    have hd : 0 < d 0 ^ 2 + d 1 ^ 2 := by
      by_contra h
      apply hz
      have h0 : d 0 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1)]
      have h1 : d 1 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1)]
      funext i
      fin_cases i
      · exact h0
      · exact h1
    refine ⟨fun p => ![d 0 * p 1 - d 1 * p 0, -(d 0 * p 0 + d 1 * p 1)], ?_, ?_, ?_⟩
    · intro p _ q _ h
      have h0 := congrFun h 0
      have h1 := congrFun h 1
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
      funext i
      fin_cases i
      · have : (d 0 ^ 2 + d 1 ^ 2) * (p 0 - q 0) = 0 := by linear_combination (-d 1) * h0 - d 0 * h1
        rcases mul_eq_zero.1 this with h | h
        · exact absurd h hd.ne'
        · exact sub_eq_zero.1 h
      · have : (d 0 ^ 2 + d 1 ^ 2) * (p 1 - q 1) = 0 := by linear_combination (d 0) * h0 - d 1 * h1
        rcases mul_eq_zero.1 this with h | h
        · exact absurd h hd.ne'
        · exact sub_eq_zero.1 h
    · intro a _ b _ c _
      have e : orient ![d 0 * a 1 - d 1 * a 0, -(d 0 * a 0 + d 1 * a 1)] ![d 0 * b 1 - d 1 * b 0, -(d 0 * b 0 + d 1 * b 1)]
          ![d 0 * c 1 - d 1 * c 0, -(d 0 * c 0 + d 1 * c 1)] = (d 0 ^ 2 + d 1 ^ 2) * orient a b c := by
        simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
      rw [e, sign_mul, sign_pos hd, one_mul]
    · intro p _ q _
      simp only [Far.orientH, Matrix.cons_val_zero]
      rw [← Left.sign_neg]
      congr 1
      ring
  | pt z =>
    obtain ⟨g, u, hgu, hgS⟩ := geometric_hahn_banach_point_closed (convex_convexHull ℝ (S : Set Point)) S.finite_toSet.isClosed_convexHull hz
    -- the linear functional in coordinates
    set n0 := g ![1, 0] with hn0
    set n1 := g ![0, 1] with hn1
    have hg : ∀ p : Point, g p = n0 * p 0 + n1 * p 1 := by
      intro p
      have e : p = p 0 • ![(1 : ℝ), 0] + p 1 • ![(0 : ℝ), 1] := by
        funext i; fin_cases i <;> simp
      conv_lhs => rw [e]
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, hn0, hn1]
      ring
    have hw : ∀ p ∈ S, 0 < n0 * (p 0 - z 0) + n1 * (p 1 - z 1) := by
      intro p hp
      have h1 := hgS p (subset_convexHull ℝ _ hp)
      rw [hg] at h1 hgu
      linarith
    by_cases hSe : S = ∅
    · subst hSe
      exact ⟨id, by simp, by simp, by simp⟩
    obtain ⟨p0, hp0⟩ := Finset.nonempty_iff_ne_empty.2 hSe
    have hn : 0 < n0 ^ 2 + n1 ^ 2 := by
      by_contra h
      have h0 : n0 = 0 := by nlinarith [sq_nonneg n0, sq_nonneg n1]
      have h1 : n1 = 0 := by nlinarith [sq_nonneg n0, sq_nonneg n1]
      have := hw p0 hp0
      rw [h0, h1] at this
      simp at this
    set f : Point → Point := fun p => ![(n1 * (p 0 - z 0) - n0 * (p 1 - z 1)) / (n0 * (p 0 - z 0) + n1 * (p 1 - z 1)),
      -1 / (n0 * (p 0 - z 0) + n1 * (p 1 - z 1))] with hf
    refine ⟨f, ?_, ?_, ?_⟩
    · intro p hp q hq h
      have hwp := hw p hp
      have hwq := hw q hq
      have h0 := congrFun h 0
      have h1 := congrFun h 1
      simp only [hf, Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
      have hww : n0 * (p 0 - z 0) + n1 * (p 1 - z 1) = n0 * (q 0 - z 0) + n1 * (q 1 - z 1) := by
        rw [div_eq_div_iff hwp.ne' hwq.ne'] at h1
        linarith
      rw [hww, div_left_inj' hwq.ne'] at h0
      funext i
      fin_cases i
      · have : (n0 ^ 2 + n1 ^ 2) * (p 0 - q 0) = 0 := by linear_combination n1 * h0 + n0 * hww
        rcases mul_eq_zero.1 this with h | h
        · exact absurd h hn.ne'
        · exact sub_eq_zero.1 h
      · have : (n0 ^ 2 + n1 ^ 2) * (p 1 - q 1) = 0 := by linear_combination (-n0) * h0 + n1 * hww
        rcases mul_eq_zero.1 this with h | h
        · exact absurd h hn.ne'
        · exact sub_eq_zero.1 h
    · intro a ha b hb c hc
      have hwa := hw a ha
      have hwb := hw b hb
      have hwc := hw c hc
      have e : orient (f a) (f b) (f c) = (n0 ^ 2 + n1 ^ 2) / ((n0 * (a 0 - z 0) + n1 * (a 1 - z 1)) * (n0 * (b 0 - z 0) + n1 * (b 1 - z 1)) *
          (n0 * (c 0 - z 0) + n1 * (c 1 - z 1))) * orient a b c := by
        have hh := frame_orient (n0 := n0) (n1 := n1) (A0 := a 0 - z 0) (A1 := a 1 - z 1) (B0 := b 0 - z 0) (B1 := b 1 - z 1)
          (C0 := c 0 - z 0) (C1 := c 1 - z 1) rfl rfl rfl hwa.ne' hwb.ne' hwc.ne'
        simp only [hf, orient, Matrix.cons_val_zero, Matrix.cons_val_one]
        rw [hh]
        congr 1
        ring
      rw [e, sign_mul, sign_pos (div_pos hn (mul_pos (mul_pos hwa hwb) hwc)), one_mul]
    · intro p hp q hq
      have hwp := hw p hp
      have hwq := hw q hq
      have e : f q 0 - f p 0 = (n0 ^ 2 + n1 ^ 2) / ((n0 * (p 0 - z 0) + n1 * (p 1 - z 1)) * (n0 * (q 0 - z 0) + n1 * (q 1 - z 1))) *
          -(orient p q z) := by
        have hh := frame_x (n0 := n0) (n1 := n1) (A0 := p 0 - z 0) (A1 := p 1 - z 1) (B0 := q 0 - z 0) (B1 := q 1 - z 1) rfl rfl hwp.ne' hwq.ne'
        simp only [hf, orient, Matrix.cons_val_zero]
        rw [hh]
        congr 1
        ring
      rw [e, sign_mul, sign_pos (div_pos hn (mul_pos hwp hwq)), one_mul, Left.sign_neg]
      rfl

end Split
