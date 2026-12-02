import Oct9.Lin

/-!
# The sign of an orientation on a cell

With `A`, `B`, `C` the half angles of three labels (`A + B + C = 0`), the orientation is a positive multiple of `U(a) sin 2A + U(b) sin 2B + U(d) sin 2C`, `U = 1/r` nondecreasing in the layer.
-/

namespace Oct9
open EncB

/-! ## Abel summation -/

theorem abel3 {u1 u2 u3 s1 s2 s3 : ℝ} (h0 : 0 ≤ u1) (h12 : u1 ≤ u2) (h23 : u2 ≤ u3) (g1 : 0 ≤ s1 + s2 + s3) (g2 : u1 < u2 → 0 ≤ s2 + s3) (g3 : u2 < u3 → 0 ≤ s3) :
    0 ≤ u1 * s1 + u2 * s2 + u3 * s3 := by
  have e : u1 * s1 + u2 * s2 + u3 * s3 = u1 * (s1 + s2 + s3) + (u2 - u1) * (s2 + s3) + (u3 - u2) * s3 := by ring
  rw [e]
  have t1 := mul_nonneg h0 g1
  have t2 : 0 ≤ (u2 - u1) * (s2 + s3) := by
    rcases h12.lt_or_eq with h | h
    · exact mul_nonneg (by linarith) (g2 h)
    · rw [h]; simp
  have t3 : 0 ≤ (u3 - u2) * s3 := by
    rcases h23.lt_or_eq with h | h
    · exact mul_nonneg (by linarith) (g3 h)
    · rw [h]; simp
  linarith

theorem abel {U : ℕ → ℝ} {la lb ld : ℕ} {sa sb sd : ℝ} (hU0 : ∀ l ∈ [la, lb, ld], 0 ≤ U l) (hU : ∀ l ∈ [la, lb, ld], ∀ l' ∈ [la, lb, ld], l ≤ l' → U l ≤ U l')
    (g : ∀ l ∈ [la, lb, ld], 0 ≤ (if l ≤ la then sa else 0) + (if l ≤ lb then sb else 0) + (if l ≤ ld then sd else 0)) :
    0 ≤ U la * sa + U lb * sb + U ld * sd := by
  have ma : la ∈ [la, lb, ld] := by simp
  have mb : lb ∈ [la, lb, ld] := by simp
  have md : ld ∈ [la, lb, ld] := by simp
  have ga := g la ma
  have gb := g lb mb
  have gd := g ld md
  have slt : ∀ {l l'}, l ∈ [la, lb, ld] → l' ∈ [la, lb, ld] → U l < U l' → l < l' := fun {l l'} hl hl' h =>
    not_le.1 fun hle => absurd (hU l' hl' l hl hle) (not_le.2 h)
  rw [if_pos le_rfl] at ga gd gb
  rcases le_total la lb with h1 | h1 <;> rcases le_total lb ld with h2 | h2 <;> rcases le_total la ld with h3 | h3
  · -- a b d
    rw [if_pos h1, if_pos h3] at ga
    rw [if_pos h2] at gb
    have := abel3 (hU0 la ma) (hU la ma lb mb h1) (hU lb mb ld md h2) (s1 := sa) (s2 := sb) (s3 := sd) (by linarith)
      (fun h => by rw [if_neg (not_le.2 (slt ma mb h))] at gb; linarith)
      (fun h => by rw [if_neg (not_le.2 (lt_of_le_of_lt h1 (slt mb md h))), if_neg (not_le.2 (slt mb md h))] at gd; linarith)
    linarith
  · -- a ≤ b ≤ d ≤ a: all equal, order a b d
    have e1 : la = lb := by omega
    have e2 : lb = ld := by omega
    subst e1; subst e2
    simp only [le_refl, if_true] at ga
    have := mul_nonneg (hU0 _ ma) ga
    linarith
  · -- a d b
    rw [if_pos h1, if_pos h3] at ga
    rw [if_pos h2] at gd
    have := abel3 (hU0 la ma) (hU la ma ld md h3) (hU ld md lb mb h2) (s1 := sa) (s2 := sd) (s3 := sb) (by linarith)
      (fun h => by rw [if_neg (not_le.2 (slt ma md h))] at gd; linarith)
      (fun h => by rw [if_neg (not_le.2 (lt_of_le_of_lt h3 (slt md mb h))), if_neg (not_le.2 (slt md mb h))] at gb; linarith)
    linarith
  · -- d a b
    rw [if_pos h3, if_pos h2] at gd
    rw [if_pos h1] at ga
    have := abel3 (hU0 ld md) (hU ld md la ma h3) (hU la ma lb mb h1) (s1 := sd) (s2 := sa) (s3 := sb) (by linarith)
      (fun h => by rw [if_neg (not_le.2 (slt md ma h))] at ga; linarith)
      (fun h => by rw [if_neg (not_le.2 (slt ma mb h)), if_neg (not_le.2 (lt_of_le_of_lt h3 (slt ma mb h)))] at gb; linarith)
    linarith
  · -- b a d
    rw [if_pos h1, if_pos h2] at gb
    rw [if_pos h3] at ga
    have := abel3 (hU0 lb mb) (hU lb mb la ma h1) (hU la ma ld md h3) (s1 := sb) (s2 := sa) (s3 := sd) (by linarith)
      (fun h => by rw [if_neg (not_le.2 (slt mb ma h))] at ga; linarith)
      (fun h => by rw [if_neg (not_le.2 (slt ma md h)), if_neg (not_le.2 (lt_of_le_of_lt h1 (slt ma md h)))] at gd; linarith)
    linarith
  · -- b d a
    rw [if_pos h1, if_pos h2] at gb
    rw [if_pos h3] at gd
    have := abel3 (hU0 lb mb) (hU lb mb ld md h2) (hU ld md la ma h3) (s1 := sb) (s2 := sd) (s3 := sa) (by linarith)
      (fun h => by rw [if_neg (not_le.2 (slt mb md h))] at gd; linarith)
      (fun h => by rw [if_neg (not_le.2 (lt_of_le_of_lt h2 (slt md ma h))), if_neg (not_le.2 (slt md ma h))] at ga; linarith)
    linarith
  · -- b ≤ a, d ≤ b, a ≤ d: all equal
    have e1 : la = lb := by omega
    have e2 : lb = ld := by omega
    subst e1; subst e2
    simp only [le_refl, if_true] at ga
    have := mul_nonneg (hU0 _ ma) ga
    linarith
  · -- d b a
    rw [if_pos h3, if_pos h2] at gd
    rw [if_pos h1] at gb
    have := abel3 (hU0 ld md) (hU ld md lb mb h2) (hU lb mb la ma h1) (s1 := sd) (s2 := sb) (s3 := sa) (by linarith)
      (fun h => by rw [if_neg (not_le.2 (slt md mb h))] at gb; linarith)
      (fun h => by rw [if_neg (not_le.2 (slt mb ma h)), if_neg (not_le.2 (lt_of_le_of_lt h2 (slt mb ma h)))] at ga; linarith)
    linarith

/-! ## Angles -/

/-- The angle `(π/16) (e · (X + 2k) + o)`. -/
noncomputable def ang (X : ℕ → ℝ) (a b d : Pt) (e : ℤ × ℤ × ℤ) (o : ℤ) : ℝ := Real.pi / 16 * (form X a b d e + ((2 * secC a b d e + o : ℤ) : ℝ))

theorem formSg_sound {B0 B1 : List ℕ} {X : ℕ → ℝ} (hc : CellOk B0 B1 X) {a b d : Pt} (ha : a.1 ∈ B0 ++ B1 ∨ X a.1 = 0) (hb : b.1 ∈ B0 ++ B1 ∨ X b.1 = 0)
    (hd : d.1 ∈ B0 ++ B1 ∨ X d.1 = 0) (e : ℤ × ℤ × ℤ) (o : ℤ) : SgOk (formSg B0 B1 a b d e o) (Real.sin (ang X a b d e o)) := by
  obtain ⟨h1, h2⟩ := rangeOf_sound hc ha hb hd e (2 * secC a b d e + o)
  exact sinSg_sound h1 h2

theorem ang_sum (X : ℕ → ℝ) (a b d : Pt) : ang X a b d (0, -1, 1) 0 + ang X a b d (1, 0, -1) 0 + ang X a b d (-1, 1, 0) 0 = 0 := by
  simp only [ang, form, secC]
  push_cast
  ring

theorem sin_sum3 {A B C : ℝ} (h : A + B + C = 0) : Real.sin (2 * A) + Real.sin (2 * B) + Real.sin (2 * C) = 4 * -(Real.sin A * Real.sin B * Real.sin C) := by
  have hC : C = -(A + B) := by linarith
  subst hC
  have e1 : (2 : ℝ) * -(A + B) = -(2 * A + 2 * B) := by ring
  have cA : Real.cos (2 * A) = 1 - 2 * Real.sin A ^ 2 := by rw [Real.cos_two_mul]; nlinarith [Real.sin_sq_add_cos_sq A]
  have cB : Real.cos (2 * B) = 1 - 2 * Real.sin B ^ 2 := by rw [Real.cos_two_mul]; nlinarith [Real.sin_sq_add_cos_sq B]
  rw [e1, Real.sin_neg, Real.sin_neg, Real.sin_add (2 * A), cA, cB, Real.sin_two_mul, Real.sin_two_mul, Real.sin_add]
  ring

theorem sin_sum2 {A B C : ℝ} (h : A + B + C = 0) : Real.sin (2 * A) + Real.sin (2 * B) = 2 * -(Real.sin C * Real.sin (A - B + Real.pi / 2)) := by
  rw [Real.sin_add_pi_div_two, Real.sin_add_sin, show (2 * A + 2 * B) / 2 = -C by linarith, show (2 * A - 2 * B) / 2 = A - B by ring, Real.sin_neg]
  ring

/-- The sum of the coefficients over the selected points. -/
theorem sumSg_sound {B0 B1 : List ℕ} {X : ℕ → ℝ} (hc : CellOk B0 B1 X) {a b d : Pt} (ha : a.1 ∈ B0 ++ B1 ∨ X a.1 = 0) (hb : b.1 ∈ B0 ++ B1 ∨ X b.1 = 0)
    (hd : d.1 ∈ B0 ++ B1 ∨ X d.1 = 0) (ia ib id : Bool) :
    SgOk (sumSg B0 B1 a b d ia ib id) ((if ia = true then Real.sin (2 * ang X a b d (0, -1, 1) 0) else 0) + (if ib = true then Real.sin (2 * ang X a b d (1, 0, -1) 0) else 0) +
      (if id = true then Real.sin (2 * ang X a b d (-1, 1, 0) 0) else 0)) := by
  have hF := fun e o => formSg_sound hc ha hb hd e o
  have hs := ang_sum X a b d
  set A := ang X a b d (0, -1, 1) 0 with hA
  set B := ang X a b d (1, 0, -1) 0 with hB
  set C := ang X a b d (-1, 1, 0) 0 with hC
  have eAB : ang X a b d (-1, -1, 2) 8 = A - B + Real.pi / 2 := by rw [hA, hB]; simp only [ang, form, secC]; push_cast; ring
  have eBC : ang X a b d (2, -1, -1) 8 = B - C + Real.pi / 2 := by rw [hB, hC]; simp only [ang, form, secC]; push_cast; ring
  have eCA : ang X a b d (-1, 2, -1) 8 = C - A + Real.pi / 2 := by rw [hA, hC]; simp only [ang, form, secC]; push_cast; ring
  have e2A : ang X a b d (0, -2, 2) 0 = 2 * A := by rw [hA]; simp only [ang, form, secC]; push_cast; ring
  have e2B : ang X a b d (2, 0, -2) 0 = 2 * B := by rw [hB]; simp only [ang, form, secC]; push_cast; ring
  have e2C : ang X a b d (-2, 2, 0) 0 = 2 * C := by rw [hC]; simp only [ang, form, secC]; push_cast; ring
  have kA := hF (0, -1, 1) 0
  have kB := hF (1, 0, -1) 0
  have kC := hF (-1, 1, 0) 0
  rw [← hA] at kA
  rw [← hB] at kB
  rw [← hC] at kC
  rcases ia with _ | _ <;> rcases ib with _ | _ <;> rcases id with _ | _ <;>
    simp only [Bool.false_eq_true, if_false, if_true, zero_add, add_zero, sumSg]
  · exact ⟨fun h => absurd h (by simp), fun h => absurd h (by simp)⟩
  · have := hF (-2, 2, 0) 0; rwa [e2C] at this
  · have := hF (2, 0, -2) 0; rwa [e2B] at this
  · have k := hF (2, -1, -1) 8
    rw [eBC] at k
    rw [sin_sum2 (show B + C + A = 0 by linarith)]
    exact sgOk_smul (by norm_num) (sgOk_neg (sgOk_mul kA k))
  · have := hF (0, -2, 2) 0; rwa [e2A] at this
  · have k := hF (-1, 2, -1) 8
    rw [eCA] at k
    rw [add_comm, sin_sum2 (show C + A + B = 0 by linarith)]
    exact sgOk_smul (by norm_num) (sgOk_neg (sgOk_mul kB k))
  · have k := hF (-1, -1, 2) 8
    rw [eAB] at k
    rw [sin_sum2 hs]
    exact sgOk_smul (by norm_num) (sgOk_neg (sgOk_mul kC k))
  · rw [sin_sum3 hs]
    exact sgOk_smul (by norm_num) (sgOk_neg (sgOk_mul (sgOk_mul kA kB) kC))

/-- **The sign on a cell.** -/
theorem cellSg_sound {B0 B1 : List ℕ} {X U : ℕ → ℝ} (hc : CellOk B0 B1 X) {a b d : Pt} (ha : a.1 ∈ B0 ++ B1 ∨ X a.1 = 0) (hb : b.1 ∈ B0 ++ B1 ∨ X b.1 = 0)
    (hd : d.1 ∈ B0 ++ B1 ∨ X d.1 = 0) (hU0 : ∀ l ∈ [a.1, b.1, d.1], 0 ≤ U l) (hU : ∀ l ∈ [a.1, b.1, d.1], ∀ l' ∈ [a.1, b.1, d.1], l ≤ l' → U l ≤ U l') :
    SgOk (cellSg B0 B1 a b d) (U a.1 * Real.sin (2 * ang X a b d (0, -1, 1) 0) + U b.1 * Real.sin (2 * ang X a b d (1, 0, -1) 0) + U d.1 * Real.sin (2 * ang X a b d (-1, 1, 0) 0)) := by
  have key := fun l => sumSg_sound hc ha hb hd (decide (l ≤ a.1)) (decide (l ≤ b.1)) (decide (l ≤ d.1))
  simp only [decide_eq_true_eq] at key
  constructor
  · intro h
    simp only [cellSg, List.all_map, List.all_eq_true, Function.comp] at h
    exact abel hU0 hU fun l hl => (key l).1 (h l hl)
  · intro h
    simp only [cellSg, List.all_map, List.all_eq_true, Function.comp] at h
    have h2 := abel (sa := -Real.sin (2 * ang X a b d (0, -1, 1) 0)) (sb := -Real.sin (2 * ang X a b d (1, 0, -1) 0)) (sd := -Real.sin (2 * ang X a b d (-1, 1, 0) 0)) hU0 hU fun l hl => by
      have h3 := (key l).2 (h l hl)
      have e : ∀ (p : Prop) [Decidable p] (x : ℝ), (if p then -x else 0) = -(if p then x else 0) := fun p _ x => by split <;> simp
      rw [e, e, e]
      linarith
    linarith

end Oct9
