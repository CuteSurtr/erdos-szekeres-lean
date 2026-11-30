import EncB4.CutSat
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
# Real-number core of the cut soundness (independent of the geometry)

A real number `X x y z` is attached to every ordered triple of codes (in `Geo4.CutSound` it is the orientation of three
points). The hypotheses below are what a real configuration provides: `X` has antisymmetric absolute values, satisfies
the three-term Grassmann–Plücker relations, is nonzero, and has the sign given by the cut.

* `row_lt`: in a row with minority product `T_mi`, `log|T_mi|` exceeds `log|T_o|`;
* `bq_false`: the weighted sum of these inequalities is `> 0`, but the exponents of all brackets cancel, so it is `0`;
* `gp_false`: three products of equal sign cannot sum to `0`.
-/

namespace EncB.Cut4

/-! ## Signs -/

/-- `x` has the sign of the bit `s` (`true` = positive) -/
def posB (s : Bool) (x : ℝ) : Prop := (s = true → 0 < x) ∧ (s = false → x < 0)

theorem posB.ne {s : Bool} {x : ℝ} (h : posB s x) : x ≠ 0 := by
  cases s
  · exact (h.2 rfl).ne
  · exact (h.1 rfl).ne'

theorem posB_mul {s s' : Bool} {x y : ℝ} (hx : posB s x) (hy : posB s' y) : posB (s == s') (x * y) := by
  cases s <;> cases s'
  · exact ⟨fun _ => mul_pos_of_neg_of_neg (hx.2 rfl) (hy.2 rfl), fun h => by simp at h⟩
  · exact ⟨fun h => by simp at h, fun _ => mul_neg_of_neg_of_pos (hx.2 rfl) (hy.1 rfl)⟩
  · exact ⟨fun h => by simp at h, fun _ => mul_neg_of_pos_of_neg (hx.1 rfl) (hy.2 rfl)⟩
  · exact ⟨fun _ => mul_pos (hx.1 rfl) (hy.1 rfl), fun h => by simp at h⟩

theorem posB_neg {s : Bool} {x : ℝ} (hx : posB s x) : posB (!s) (-x) := by
  cases s
  · exact ⟨fun _ => by linarith [hx.2 rfl], fun h => by simp at h⟩
  · exact ⟨fun h => by simp at h, fun _ => by linarith [hx.1 rfl]⟩

/-! ## The three-term inequality -/

/-- If `t0` has the minority sign, it is larger in absolute value than each other summand. -/
theorem three_min {t0 t1 t2 : ℝ} {b0 b1 b2 : Bool} (h0 : posB b0 t0) (h1 : posB b1 t1) (h2 : posB b2 t2)
    (hs : t0 + t1 + t2 = 0) (hm1 : b0 ≠ b1) (hm2 : b0 ≠ b2) : |t1| < |t0| ∧ |t2| < |t0| := by
  cases b0 <;> cases b1 <;> cases b2 <;> simp at hm1 hm2
  · have p0 := h0.2 rfl; have p1 := h1.1 rfl; have p2 := h2.1 rfl
    rw [abs_of_neg p0, abs_of_pos p1, abs_of_pos p2]
    constructor <;> linarith
  · have p0 := h0.1 rfl; have p1 := h1.2 rfl; have p2 := h2.2 rfl
    rw [abs_of_pos p0, abs_of_neg p1, abs_of_neg p2]
    constructor <;> linarith

/-- Three products of one sign cannot sum to `0`. -/
theorem three_same {t0 t1 t2 : ℝ} {b : Bool} (h0 : posB b t0) (h1 : posB b t1) (h2 : posB b t2)
    (hs : t0 + t1 + t2 = 0) : False := by
  cases b
  · linarith [h0.2 rfl, h1.2 rfl, h2.2 rfl]
  · linarith [h0.1 rfl, h1.1 rfl, h2.1 rfl]

/-! ## Coefficient sums (list arithmetic) -/

/-- Value of an association list of (key, coefficient). -/
def evalC (g : ℕ → ℝ) (l : List (ℕ × ℤ)) : ℝ := (l.map fun p => (p.2 : ℝ) * g p.1).sum

theorem evalC_cons (g : ℕ → ℝ) (p : ℕ × ℤ) (l : List (ℕ × ℤ)) : evalC g (p :: l) = (p.2 : ℝ) * g p.1 + evalC g l := by
  simp [evalC]

theorem evalC_addC (g : ℕ → ℝ) (k : ℕ) (w : ℤ) : ∀ l, evalC g (addC k w l) = (w : ℝ) * g k + evalC g l
  | [] => by simp [addC, evalC]
  | (k', w') :: l => by
    simp only [addC]
    split
    · next h =>
      subst h
      rw [evalC_cons, evalC_cons]
      push_cast
      ring
    · rw [evalC_cons, evalC_cons, evalC_addC g k w l]
      ring

theorem evalC_coeffs (g : ℕ → ℝ) : ∀ es, evalC g (coeffs es) = evalC g es
  | [] => rfl
  | e :: es => by
    rw [coeffs, List.foldr_cons, evalC_addC]
    show _ + evalC g (coeffs es) = _
    rw [evalC_coeffs g es, evalC_cons]

theorem evalC_zero (g : ℕ → ℝ) : ∀ {l : List (ℕ × ℤ)}, (∀ e ∈ l, e.2 = 0) → evalC g l = 0
  | [], _ => by simp [evalC]
  | e :: l, h => by
    rw [evalC_cons, h e List.mem_cons_self, evalC_zero g (fun e' he => h e' (List.mem_cons_of_mem _ he))]
    simp

theorem evalC_append (g : ℕ → ℝ) (l1 l2 : List (ℕ × ℤ)) : evalC g (l1 ++ l2) = evalC g l1 + evalC g l2 := by
  simp [evalC]

theorem evalC_flatMap (g : ℕ → ℝ) {α : Type} (f : α → List (ℕ × ℤ)) : ∀ l : List α,
    evalC g (l.flatMap f) = (l.map fun a => evalC g (f a)).sum
  | [] => by simp [evalC]
  | a :: l => by
    rw [List.flatMap_cons, evalC_append, evalC_flatMap g f l, List.map_cons, List.sum_cons]

/-! ## Rows: the weighted inequalities -/

/-- What one row of a biquadratic cut contributes: `w · (g k₁ + g k₂ − g k₃ − g k₄)`. -/
def rowVal (g : ℕ → ℝ) (r : Row) : ℝ :=
  (r.w : ℝ) * ((g (keyT (r.trip r.mi).1) + g (keyT (r.trip r.mi).2)) -
    (g (keyT (r.trip r.o).1) + g (keyT (r.trip r.o).2)))

theorem evalC_rowEntries (g : ℕ → ℝ) (r : Row) : evalC g (rowEntries r) = rowVal g r := by
  simp only [rowEntries, evalC, rowVal, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  push_cast
  ring

/-- **No real configuration satisfies a biquadratic cut**: if every row has `rowVal g r > 0` and the bracket exponents
cancel, contradiction. -/
theorem bq_false {g : ℕ → ℝ} {rows : List Row} (hne : rows ≠ [])
    (hcancel : ∀ e ∈ coeffs (rows.flatMap rowEntries), e.2 = 0)
    (hrow : ∀ r ∈ rows, 0 < rowVal g r) : False := by
  have hsum : evalC g (rows.flatMap rowEntries) = (rows.map fun r => rowVal g r).sum := by
    rw [evalC_flatMap]
    simp only [evalC_rowEntries]
  have h0 : evalC g (rows.flatMap rowEntries) = 0 := by
    rw [← evalC_coeffs]
    exact evalC_zero g hcancel
  have hpos : 0 < (rows.map fun r => rowVal g r).sum := by
    apply List.sum_pos
    · intro x hx
      obtain ⟨r, hr, rfl⟩ := List.mem_map.1 hx
      exact hrow r hr
    · simpa using hne
  rw [hsum] at h0
  exact absurd h0 hpos.ne'

end EncB.Cut4
