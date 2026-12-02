import ErdosSzekeres.Definitions
import ErdosSzekeres.Orientation
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The chord lemma (RESULTS row D9, record `CHORD20261105` §1)

For nested regular `m`-gons about the origin: when two of three points lie on one layer, the orientation sign is fixed by the
phases alone, whatever the radii are, as soon as the third point does not point towards the chord.
-/

namespace ChordLean

open ErdosSzekeres Real

/-- The point with polar coordinates `(r, a)`. -/
noncomputable def pol (r a : ℝ) : Point := ![r * cos a, r * sin a]

/-- The orientation of a chord of a circle about the origin and a third point: `γ` is the direction of the outer normal of
the chord, `h` half of its angle. -/
theorem orient_chord (ρ r γ h β : ℝ) :
    orient (pol ρ (γ - h)) (pol ρ (γ + h)) (pol r β) = 2 * ρ * sin h * (ρ * cos h - r * cos (β - γ)) := by
  simp only [orient, pol, Matrix.cons_val_zero, Matrix.cons_val_one]
  rw [cos_sub γ h, cos_add γ h, sin_sub γ h, sin_add γ h, cos_sub β γ]
  linear_combination (2 * ρ ^ 2 * sin h * cos h) * sin_sq_add_cos_sq γ

/-- **Chord lemma, part 1.** Two points of a circle about the origin at angle `φ < π`, and a third point whose direction makes
an angle of at least `90°` with the outer normal of the chord: the triple is counterclockwise. -/
theorem chord {ρ r α φ β : ℝ} (hρ : 0 < ρ) (hr : 0 ≤ r) (hφ : 0 < φ) (hφ' : φ < π) (hang : cos (β - (α + φ / 2)) ≤ 0) :
    0 < orient (pol ρ α) (pol ρ (α + φ)) (pol r β) := by
  have e1 : α = α + φ / 2 - φ / 2 := by ring
  have e2 : α + φ = α + φ / 2 + φ / 2 := by ring
  have key := orient_chord ρ r (α + φ / 2) (φ / 2) β
  rw [← e1, ← e2] at key
  rw [key]
  have hs : 0 < sin (φ / 2) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hc : 0 < cos (φ / 2) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have h1 : 0 < ρ * cos (φ / 2) := mul_pos hρ hc
  have h2 : r * cos (β - (α + φ / 2)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hr hang
  have h3 : 0 < ρ * cos (φ / 2) - r * cos (β - (α + φ / 2)) := by linarith
  positivity

/-- **Chord lemma, part 2 (diameter).** The orientation of `q`, `-q` and `p` is `2|q|` times the product of `p` with the unit
normal of `q` rotated by `-90°`. -/
theorem diameter (ρ α : ℝ) (p : Point) :
    orient (pol ρ α) (-pol ρ α) p = 2 * ρ * (p 0 * cos (α - π / 2) + p 1 * sin (α - π / 2)) := by
  rw [cos_sub_pi_div_two, sin_sub_pi_div_two]
  simp only [orient, pol, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

/-! ## The rules for nested regular polygons -/

/-- The vertex `(i, k)` of nested regular `m`-gons with radii `R` and phases `θ`. -/
noncomputable def vert (m : ℕ) (R θ : ℕ → ℝ) (i : ℕ) (k : ℤ) : Point := pol (R i) (θ i + 2 * π * k / m)

/-- **The chord rule.** Two vertices of layer `j` less than half a turn apart, and any vertex of any layer in a direction that
makes an angle of at least `90°` with the outer normal of their chord: counterclockwise, for all radii. -/
theorem chord_rule {m : ℕ} {R θ : ℕ → ℝ} (hR : ∀ i, 0 < R i) {i j : ℕ} {k l : ℤ} {d : ℕ} (hd : 0 < d) (hd2 : 2 * d < m)
    (hang : cos (θ i + 2 * π * l / m - (θ j + 2 * π * k / m + π * d / m)) ≤ 0) :
    0 < orient (vert m R θ j k) (vert m R θ j (k + d)) (vert m R θ i l) := by
  have hm : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hdm : 2 * (d : ℝ) < m := by exact_mod_cast hd2
  have e : θ j + 2 * π * ((k + d : ℤ) : ℝ) / m = θ j + 2 * π * k / m + 2 * π * d / m := by
    push_cast; ring
  unfold vert
  rw [e]
  refine chord (hR j) (hR i).le (by positivity) ?_ ?_
  · rw [div_lt_iff₀ hm]
    nlinarith [pi_pos]
  · have e' : 2 * π * (d : ℝ) / m / 2 = π * d / m := by ring
    rw [e']
    exact hang

/-- **The diameter rule.** Two antipodal vertices of layer `j` (`m = 2h`) and any vertex: the sign is that of the cosine of the
angle between the vertex and the direction of `(j, k)` rotated by `-90°`, for all radii. -/
theorem diameter_rule {m h : ℕ} (hm : m = 2 * h) (h0 : 0 < h) {R θ : ℕ → ℝ} (hR : ∀ i, 0 < R i) {i j : ℕ} {k l : ℤ} :
    SignType.sign (orient (vert m R θ j k) (vert m R θ j (k + h)) (vert m R θ i l)) =
      SignType.sign (cos (θ i + 2 * π * l / m - (θ j + 2 * π * k / m - π / 2))) := by
  have hh : (h : ℝ) ≠ 0 := by exact_mod_cast h0.ne'
  have e : θ j + 2 * π * ((k + h : ℤ) : ℝ) / m = θ j + 2 * π * k / m + π := by
    subst hm; push_cast; field_simp; ring
  have en : vert m R θ j (k + h) = -vert m R θ j k := by
    unfold vert
    rw [e]
    funext x
    fin_cases x <;> simp [pol, cos_add_pi, sin_add_pi]
  rw [en]
  unfold vert
  rw [diameter]
  have key : 2 * R j * (pol (R i) (θ i + 2 * π * l / m) 0 * cos (θ j + 2 * π * k / m - π / 2) +
      pol (R i) (θ i + 2 * π * l / m) 1 * sin (θ j + 2 * π * k / m - π / 2)) =
      2 * R j * R i * cos (θ i + 2 * π * l / m - (θ j + 2 * π * k / m - π / 2)) := by
    rw [cos_sub (θ i + 2 * π * l / m)]
    simp only [pol, Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  rw [key, sign_mul, sign_pos (mul_pos (mul_pos two_pos (hR j)) (hR i)), one_mul]

end ChordLean
