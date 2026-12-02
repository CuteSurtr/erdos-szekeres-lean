import Model56.Data
import Mathlib.Data.Sign.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# The abstract 4-fold 56-point model is not realizable (RESULTS row D10)

The label `4l + s` is the point `s` of layer `l`; the rotation by 90 degrees takes `s` to `s + 1 (mod 4)`. A biquadratic final polynomial on the layers
11, 12, 13 (`certRows`, 35 comparisons with weights) refutes every placement of the 56 points that is symmetric and has the signs of the model. The method is that of
`MIN12LEAN20261201`, with the determinants of a rotation orbit identified.
-/

namespace Model56

/-- The orientation determinant of three points. -/
def det {R : Type*} [CommRing R] (p q r : R × R) : R := (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)

/-- The sign of the labels `i < j < k`. -/
def bit (i j k : Fin 56) : SignType :=
  if table.testBit (k.val * (k.val - 1) * (k.val - 2) / 6 + j.val * (j.val - 1) / 2 + i.val) then 1 else -1

/-- **The signs of the model** (alternating). -/
def chi (i j k : Fin 56) : SignType :=
  if i.val < j.val then
    if j.val < k.val then bit i j k else if i.val < k.val then -bit i k j else bit k i j
  else if i.val < k.val then -bit j i k
  else if j.val < k.val then bit j k i else -bit k j i

/-- The rotation of the labels. -/
def rotLab (p : Fin 56) : Fin 56 := ⟨p.val / 4 * 4 + (p.val % 4 + 1) % 4, by omega⟩

theorem bit_ne (i j k : Fin 56) : bit i j k ≠ 0 := by
  unfold bit
  split <;> decide

theorem neg_ne {s : SignType} (h : s ≠ 0) : -s ≠ 0 := by revert h; cases s <;> decide

theorem chi_ne (i j k : Fin 56) : chi i j k ≠ 0 := by
  unfold chi
  split_ifs
  · exact bit_ne i j k
  · exact neg_ne (bit_ne i k j)
  · exact bit_ne k i j
  · exact neg_ne (bit_ne j i k)
  · exact bit_ne j k i
  · exact neg_ne (bit_ne k j i)

/-! ## The sign table is consistent -/

/-- The table is symmetric under the rotation. -/
def rotOk : Bool := (List.finRange 56).all fun k => (List.finRange 56).all fun j => !decide (j.val < k.val) ||
  (List.finRange 56).all fun i => !decide (i.val < j.val) || decide (chi (rotLab i) (rotLab j) (rotLab k) = bit i j k)

theorem rot_ok : rotOk = true := by decide +kernel

/-! ## The certificate -/

/-- Four distinct labels. -/
def dist4 (a b c d : Fin 56) : Bool := a != b && a != c && a != d && b != c && b != d && c != d

/-- The code of the sorted triple. -/
def key (i j k : Fin 56) : ℕ :=
  if i.val < j.val then
    if j.val < k.val then (i.val * 56 + j.val) * 56 + k.val
    else if i.val < k.val then (i.val * 56 + k.val) * 56 + j.val else (k.val * 56 + i.val) * 56 + j.val
  else if i.val < k.val then (j.val * 56 + i.val) * 56 + k.val
  else if j.val < k.val then (j.val * 56 + k.val) * 56 + i.val else (k.val * 56 + j.val) * 56 + i.val

/-- The code of the rotation orbit of a triple. -/
def okey (i j k : Fin 56) : ℕ :=
  min (min (key i j k) (key (rotLab i) (rotLab j) (rotLab k)))
    (min (key (rotLab (rotLab i)) (rotLab (rotLab j)) (rotLab (rotLab k)))
      (key (rotLab (rotLab (rotLab i))) (rotLab (rotLab (rotLab j))) (rotLab (rotLab (rotLab k)))))

/-- The two triples of a term. -/
def trip (a b c d e : Fin 56) : Fin 3 → (Fin 56 × Fin 56 × Fin 56) × (Fin 56 × Fin 56 × Fin 56)
  | 0 => ((a, b, c), (a, d, e))
  | 1 => ((a, b, d), (a, c, e))
  | 2 => ((a, b, e), (a, c, d))

/-- The sign of a term. -/
def sgn (a b c d e : Fin 56) (w : Fin 3) : SignType :=
  let t := trip a b c d e w
  let s := chi t.1.1 t.1.2.1 t.1.2.2 * chi t.2.1 t.2.2.1 t.2.2.2
  if w = 1 then -s else s

/-- The keys of a term. -/
def keys (a b c d e : Fin 56) (w : Fin 3) : List ℕ :=
  let t := trip a b c d e w
  [okey t.1.1 t.1.2.1 t.1.2.2, okey t.2.1 t.2.2.1 t.2.2.2]

/-- Five distinct labels. -/
def dist5 (a b c d e : Fin 56) : Bool := dist4 a b c d && a != e && b != e && c != e && d != e

/-- The five labels of a comparison are distinct, its first term has the sign opposite to the two others. -/
def rowOk (r : Fin 56 × Fin 56 × Fin 56 × Fin 56 × Fin 56 × Fin 3 × Fin 3) : Bool :=
  dist5 r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 && r.2.2.2.2.2.1 != r.2.2.2.2.2.2 &&
    ([0, 1, 2] : List (Fin 3)).all fun w => w == r.2.2.2.2.2.1 ||
      sgn r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 w != sgn r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 r.2.2.2.2.2.1

theorem rows_ok : (certRows.all fun r => rowOk r.1) = true := by decide +kernel

/-- The comparisons, repeated according to their weights. -/
def rows : List (Fin 56 × Fin 56 × Fin 56 × Fin 56 × Fin 56 × Fin 3 × Fin 3) := certRows.flatMap fun r => List.replicate r.2 r.1

/-- The keys of the larger terms. -/
def bigKeys : List ℕ := rows.flatMap fun r => keys r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 r.2.2.2.2.2.1

/-- The keys of the smaller terms. -/
def smallKeys : List ℕ := rows.flatMap fun r => keys r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 r.2.2.2.2.2.2

theorem rows_cancel : bigKeys.Perm smallKeys := by decide +kernel

theorem rows_len : rows.length = 206 := by decide +kernel

theorem rows_ne : rows ≠ [] := fun h => by
  have := rows_len
  rw [h] at this
  simp at this

/-! ### The real part -/

/-- The label of a number. -/
def lab (m : ℕ) : Fin 56 := ⟨m % 56, Nat.mod_lt _ (by norm_num)⟩

/-- The logarithm of the absolute determinant of the triple with a given key. -/
noncomputable def G (P : Fin 56 → ℝ × ℝ) (n : ℕ) : ℝ :=
  Real.log |det (P (lab (n / 3136))) (P (lab (n / 56))) (P (lab n))|

theorem G_code (P : Fin 56 → ℝ × ℝ) (x y z : Fin 56) :
    G P ((x.val * 56 + y.val) * 56 + z.val) = Real.log |det (P x) (P y) (P z)| := by
  have hx := x.isLt
  have hy := y.isLt
  have hz := z.isLt
  have h1 : lab (((x.val * 56 + y.val) * 56 + z.val) / 3136) = x := Fin.ext (by simp only [lab]; omega)
  have h2 : lab (((x.val * 56 + y.val) * 56 + z.val) / 56) = y := Fin.ext (by simp only [lab]; omega)
  have h3 : lab ((x.val * 56 + y.val) * 56 + z.val) = z := Fin.ext (by simp only [lab]; omega)
  rw [G, h1, h2, h3]

theorem abs_swap (p q r : ℝ × ℝ) : |det q p r| = |det p q r| := by
  rw [show det q p r = -det p q r by simp only [det]; ring, abs_neg]

theorem abs_cyc (p q r : ℝ × ℝ) : |det q r p| = |det p q r| := by
  rw [show det q r p = det p q r by simp only [det]; ring]

theorem G_key (P : Fin 56 → ℝ × ℝ) (i j k : Fin 56) : G P (key i j k) = Real.log |det (P i) (P j) (P k)| := by
  unfold key
  split_ifs
  · rw [G_code]
  · rw [G_code, ← abs_cyc (P i) (P k) (P j), abs_swap, ← abs_cyc, ← abs_cyc, ← abs_cyc]
  · rw [G_code, abs_cyc (P k) (P i) (P j)]
  · rw [G_code, abs_swap]
  · rw [G_code, ← abs_cyc (P i) (P j) (P k)]
  · rw [G_code, abs_swap, abs_cyc (P i) (P j) (P k)]

theorem abs_rot {P : Fin 56 → ℝ × ℝ} (hrot : ∀ p, P (rotLab p) = (-(P p).2, (P p).1)) (i j k : Fin 56) :
    |det (P (rotLab i)) (P (rotLab j)) (P (rotLab k))| = |det (P i) (P j) (P k)| := by
  rw [hrot, hrot, hrot]
  congr 1
  simp only [det]
  ring

theorem G_okey {P : Fin 56 → ℝ × ℝ} (hrot : ∀ p, P (rotLab p) = (-(P p).2, (P p).1)) (i j k : Fin 56) :
    G P (okey i j k) = Real.log |det (P i) (P j) (P k)| := by
  have h0 := G_key P i j k
  have h1 : G P (key (rotLab i) (rotLab j) (rotLab k)) = Real.log |det (P i) (P j) (P k)| := by rw [G_key, abs_rot hrot]
  have h2 : G P (key (rotLab (rotLab i)) (rotLab (rotLab j)) (rotLab (rotLab k))) = Real.log |det (P i) (P j) (P k)| := by
    rw [G_key, abs_rot hrot, abs_rot hrot]
  have h3 : G P (key (rotLab (rotLab (rotLab i))) (rotLab (rotLab (rotLab j))) (rotLab (rotLab (rotLab k)))) = Real.log |det (P i) (P j) (P k)| := by
    rw [G_key, abs_rot hrot, abs_rot hrot, abs_rot hrot]
  have hmin : ∀ x y : ℕ, G P x = Real.log |det (P i) (P j) (P k)| → G P y = Real.log |det (P i) (P j) (P k)| →
      G P (min x y) = Real.log |det (P i) (P j) (P k)| := by
    intro x y hx hy
    rcases min_choice x y with h | h <;> rw [h]
    · exact hx
    · exact hy
  exact hmin _ _ (hmin _ _ h0 h1) (hmin _ _ h2 h3)

/-- A term of the Grassmann–Plücker relation. -/
noncomputable def T (P : Fin 56 → ℝ × ℝ) (a b c d e : Fin 56) (w : Fin 3) : ℝ :=
  let t := trip a b c d e w
  let x := det (P t.1.1) (P t.1.2.1) (P t.1.2.2) * det (P t.2.1) (P t.2.2.1) (P t.2.2.2)
  if w = 1 then -x else x

theorem T_zero (P : Fin 56 → ℝ × ℝ) (a b c d e : Fin 56) :
    T P a b c d e 0 = det (P a) (P b) (P c) * det (P a) (P d) (P e) := by
  simp only [T, trip]
  rw [if_neg (by decide)]

theorem T_one (P : Fin 56 → ℝ × ℝ) (a b c d e : Fin 56) :
    T P a b c d e 1 = -(det (P a) (P b) (P d) * det (P a) (P c) (P e)) := by
  simp only [T, trip]
  rw [if_pos (by decide)]

theorem T_two (P : Fin 56 → ℝ × ℝ) (a b c d e : Fin 56) :
    T P a b c d e 2 = det (P a) (P b) (P e) * det (P a) (P c) (P d) := by
  simp only [T, trip]
  rw [if_neg (by decide)]

theorem T_sum (P : Fin 56 → ℝ × ℝ) (a b c d e : Fin 56) : T P a b c d e 0 + T P a b c d e 1 + T P a b c d e 2 = 0 := by
  rw [T_zero, T_one, T_two]
  simp only [det]
  ring

theorem three_lt (t : Fin 3 → ℝ) (hsum : t 0 + t 1 + t 2 = 0) {mi o : Fin 3} (hmo : mi ≠ o)
    (hp : ∀ w, w ≠ mi → 0 < t w) : t o < -t mi := by
  obtain rfl | rfl | rfl : mi = 0 ∨ mi = 1 ∨ mi = 2 := by fin_cases mi <;> simp
  · have a := hp 1 (by decide)
    have b := hp 2 (by decide)
    obtain rfl | rfl : o = 1 ∨ o = 2 := by fin_cases o <;> simp_all
    all_goals linarith
  · have a := hp 0 (by decide)
    have b := hp 2 (by decide)
    obtain rfl | rfl : o = 0 ∨ o = 2 := by fin_cases o <;> simp_all
    all_goals linarith
  · have a := hp 0 (by decide)
    have b := hp 1 (by decide)
    obtain rfl | rfl : o = 0 ∨ o = 1 := by fin_cases o <;> simp_all
    all_goals linarith

section
variable {P : Fin 56 → ℝ × ℝ}
  (hP : ∀ i j k : Fin 56, i ≠ j → i ≠ k → j ≠ k → SignType.sign (det (P i) (P j) (P k)) = chi i j k)
include hP

theorem T_sign {a b c d e : Fin 56} (h : dist5 a b c d e = true) (w : Fin 3) :
    SignType.sign (T P a b c d e w) = sgn a b c d e w := by
  simp only [dist5, dist4, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨hab, hac⟩, had⟩, hbc⟩, hbd⟩, hcd⟩, hae⟩, hbe⟩, hce⟩, hde⟩ := h
  fin_cases w
  · simp only [T, sgn, trip, Fin.zero_eta, Fin.isValue, zero_ne_one, if_false, sign_mul]
    rw [hP a b c hab hac hbc, hP a d e had hae hde]
  · simp only [T, sgn, trip, Fin.mk_one, Fin.isValue, if_true, Left.sign_neg, sign_mul]
    rw [hP a b d hab had hbd, hP a c e hac hae hce]
  · simp only [T, sgn, trip, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, if_false, sign_mul]
    rw [hP a b e hab hae hbe, hP a c d hac had hcd]

theorem T_ne {a b c d e : Fin 56} (h : dist5 a b c d e = true) (w : Fin 3) : T P a b c d e w ≠ 0 := by
  intro h0
  have h1 := T_sign hP h w
  rw [h0, sign_zero] at h1
  simp only [dist5, dist4, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨hab, hac⟩, had⟩, hbc⟩, hbd⟩, hcd⟩, hae⟩, hbe⟩, hce⟩, hde⟩ := h
  have key : sgn a b c d e w ≠ 0 := by
    fin_cases w
    · simp only [sgn, trip, Fin.zero_eta, Fin.isValue, zero_ne_one, if_false]
      exact mul_ne_zero (chi_ne a b c) (chi_ne a d e)
    · simp only [sgn, trip, Fin.mk_one, Fin.isValue, if_true]
      exact neg_ne (mul_ne_zero (chi_ne a b d) (chi_ne a c e))
    · simp only [sgn, trip, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, if_false]
      exact mul_ne_zero (chi_ne a b e) (chi_ne a c d)
  exact key h1.symm

omit hP in
theorem log_T (hrot : ∀ p, P (rotLab p) = (-(P p).2, (P p).1)) (a b c d e : Fin 56) (w : Fin 3) (hne : T P a b c d e w ≠ 0) :
    Real.log |T P a b c d e w| = ((keys a b c d e w).map (G P)).sum := by
  have h : |T P a b c d e w| = |det (P (trip a b c d e w).1.1) (P (trip a b c d e w).1.2.1) (P (trip a b c d e w).1.2.2)| *
      |det (P (trip a b c d e w).2.1) (P (trip a b c d e w).2.2.1) (P (trip a b c d e w).2.2.2)| := by
    rw [← abs_mul]
    simp only [T]
    split
    · rw [abs_neg]
    · rfl
  have hne' := abs_ne_zero.2 hne
  rw [h] at hne'
  rw [h, Real.log_mul (left_ne_zero_of_mul hne') (right_ne_zero_of_mul hne')]
  simp only [keys, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, G_okey hrot]

/-- A comparison. -/
theorem row_lt (hrot : ∀ p, P (rotLab p) = (-(P p).2, (P p).1)) {a b c d e : Fin 56} {mi o : Fin 3} (h : dist5 a b c d e = true) (hmo : mi ≠ o)
    (hs : ∀ w : Fin 3, w ≠ mi → sgn a b c d e w ≠ sgn a b c d e mi) :
    ((keys a b c d e o).map (G P)).sum < ((keys a b c d e mi).map (G P)).sum := by
  have hn := T_ne hP h
  rw [← log_T hrot a b c d e o (hn o), ← log_T hrot a b c d e mi (hn mi)]
  refine Real.log_lt_log (abs_pos.2 (hn o)) ?_
  have hsum := T_sum P a b c d e
  have hopp : ∀ w : Fin 3, w ≠ mi → (0 < T P a b c d e w ↔ T P a b c d e mi < 0) := by
    intro w hw
    have h1 := hs w hw
    rw [← T_sign hP h w, ← T_sign hP h mi] at h1
    rcases lt_or_gt_of_ne (hn w) with hw0 | hw0 <;> rcases lt_or_gt_of_ne (hn mi) with hm0 | hm0
    · rw [sign_neg hw0, sign_neg hm0] at h1; exact absurd rfl h1
    · constructor <;> intro <;> linarith
    · constructor <;> intro <;> assumption
    · rw [sign_pos hw0, sign_pos hm0] at h1; exact absurd rfl h1
  have hneg : ∀ w : Fin 3, w ≠ mi → (T P a b c d e w < 0 ↔ 0 < T P a b c d e mi) := by
    intro w hw
    have h1 := hopp w hw
    rcases lt_or_gt_of_ne (hn w) with hw0 | hw0 <;> rcases lt_or_gt_of_ne (hn mi) with hm0 | hm0
    · exact absurd (h1.2 hm0) (by linarith)
    · exact ⟨fun _ => hm0, fun _ => hw0⟩
    · constructor <;> intro <;> linarith
    · exact absurd (h1.1 hw0) (by linarith)
  rcases lt_or_gt_of_ne (hn mi) with hm | hm
  · have hp : ∀ w : Fin 3, w ≠ mi → 0 < T P a b c d e w := fun w hw => (hopp w hw).2 hm
    rw [abs_of_neg hm, abs_of_pos (hp o (Ne.symm hmo))]
    exact three_lt (T P a b c d e) hsum hmo hp
  · have hp : ∀ w : Fin 3, w ≠ mi → T P a b c d e w < 0 := fun w hw => (hneg w hw).2 hm
    rw [abs_of_pos hm, abs_of_neg (hp o (Ne.symm hmo))]
    have h1 := three_lt (fun w => -T P a b c d e w) (by linarith) hmo fun w hw => by linarith [hp w hw]
    linarith

end

theorem sum_flatMap_lt {α : Type*} (g : ℕ → ℝ) (f f' : α → List ℕ) : ∀ l : List α, l ≠ [] →
    (∀ r ∈ l, ((f r).map g).sum < ((f' r).map g).sum) → ((l.flatMap f).map g).sum < ((l.flatMap f').map g).sum
  | [], h, _ => absurd rfl h
  | [r], _, h => by simpa using h r (by simp)
  | r :: r' :: l, _, h => by
    have h1 := h r (by simp)
    have h2 := sum_flatMap_lt g f f' (r' :: l) (by simp) fun x hx => h x (List.mem_cons_of_mem _ hx)
    rw [List.flatMap_cons, List.flatMap_cons (f := f'), List.map_append, List.map_append, List.sum_append, List.sum_append]
    exact add_lt_add h1 h2

/-- The signs of all triples follow from those of the sorted ones. -/
theorem sign_all {P : Fin 56 → ℝ × ℝ} (hP : ∀ i j k : Fin 56, i < j → j < k → SignType.sign (det (P i) (P j) (P k)) = chi i j k) (i j k : Fin 56)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) : SignType.sign (det (P i) (P j) (P k)) = chi i j k := by
  have hb : ∀ i j k : Fin 56, i.val < j.val → j.val < k.val → SignType.sign (det (P i) (P j) (P k)) = bit i j k := by
    intro i j k h1 h2
    have h := hP i j k h1 h2
    unfold chi at h
    rwa [if_pos h1, if_pos h2] at h
  have nij : i.val ≠ j.val := fun h => hij (Fin.ext h)
  have nik : i.val ≠ k.val := fun h => hik (Fin.ext h)
  have njk : j.val ≠ k.val := fun h => hjk (Fin.ext h)
  have sw : ∀ p q r : ℝ × ℝ, det p q r = -det p r q := fun p q r => by simp only [det]; ring
  have cy : ∀ p q r : ℝ × ℝ, det p q r = det r p q := fun p q r => by simp only [det]; ring
  unfold chi
  split_ifs with h1 h2 h3 h4 h5
  · exact hb i j k h1 h2
  · rw [sw, Left.sign_neg, hb i k j h3 (by omega)]
  · rw [cy, hb k i j (by omega) h1]
  · rw [cy, cy, sw, Left.sign_neg, cy, cy, cy, hb j i k (by omega) h4]
  · rw [cy, cy, hb j k i h5 (by omega)]
  · rw [cy, sw, Left.sign_neg, hb k j i (by omega) (by omega)]

/-- **The model is not realizable:** no 56 points of the real plane, symmetric under the rotation by 90 degrees about the origin, have its signs. -/
theorem not_realizable : ¬∃ P : Fin 56 → ℝ × ℝ, (∀ p, P (rotLab p) = (-(P p).2, (P p).1)) ∧
    ∀ i j k : Fin 56, i < j → j < k → SignType.sign (det (P i) (P j) (P k)) = chi i j k := by
  rintro ⟨P, hrot, hP⟩
  have hP' := sign_all hP
  have hlt : (smallKeys.map (G P)).sum < (bigKeys.map (G P)).sum := by
    refine sum_flatMap_lt (G P) _ _ rows rows_ne fun r hr => ?_
    obtain ⟨x, hx, hxr⟩ := List.mem_flatMap.1 hr
    have hr' : r = x.1 := List.eq_of_mem_replicate hxr
    subst hr'
    have h := List.all_eq_true.1 rows_ok x hx
    simp only [rowOk, Bool.and_eq_true, bne_iff_ne, ne_eq, List.all_eq_true] at h
    refine row_lt hP' hrot h.1.1 h.1.2 fun w hw => ?_
    have h3 := h.2 w (by fin_cases w <;> simp)
    simp only [Bool.or_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h3
    exact h3.resolve_left hw
  have heq := (rows_cancel.map (G P)).sum_eq
  linarith

end Model56
