import Geo4.RealCut
import ES8Geo.ModelOfLabelling

/-!
# Cut soundness: every cut clause holds for a real labelling (the real half of the fourfold 32 theorem)

For a polar labelling `L` of a centre-free 32-point set `T` (general position, invariant under the rotation by `π/2`),
the orientation `orient (L.P a) (L.P b) (L.P c)` of three distinct valid labels is nonzero and has the sign `L.chi`.
Real numbers satisfy the three-term Grassmann–Plücker relation, so a cut (`Cut.ok = true`) cannot have all the signs it
forbids: a false clause would make the listed signs true (`chi_of_clause_false`), and then

* a `gp` cut has three products of equal sign that sum to `0`;
* a `bq` cut's rows give strict inequalities `log|T_mi| > log|T_o|`; their integer combination (weights from the cut)
  is `> 0`, but all bracket exponents cancel, so it is `0`.

Nothing in this file evaluates a formula or a certificate.
-/

namespace EncB.Cut4
open ErdosSzekeres ErdosSzekeres.LayerLemma EncB.Geo

/-! ## Orientation of three codes -/

/-- The orientation of the points of three codes. -/
noncomputable def oc (p : ℕ → Point) (x y z : ℕ) : ℝ := orient (p x) (p y) (p z)

theorem oc_swap12 (p : ℕ → Point) (x y z : ℕ) : oc p y x z = -oc p x y z := by
  simp only [oc, orient]; ring

theorem oc_swap23 (p : ℕ → Point) (x y z : ℕ) : oc p x z y = -oc p x y z := by
  simp only [oc, orient]; ring

/-- The three-term Grassmann–Plücker relation. -/
theorem oc_gp (p : ℕ → Point) (a b c d e : ℕ) :
    oc p a b c * oc p a d e - oc p a b d * oc p a c e + oc p a b e * oc p a c d = 0 := by
  simp only [oc, orient]; ring

theorem abs_oc_swap12 (p : ℕ → Point) (x y z : ℕ) : |oc p y x z| = |oc p x y z| := by
  rw [oc_swap12, abs_neg]

theorem abs_oc_swap23 (p : ℕ → Point) (x y z : ℕ) : |oc p x z y| = |oc p x y z| := by
  rw [oc_swap23, abs_neg]

/-! ## Absolute values by key -/

/-- The absolute value of the bracket of a key `(x·32 + y)·32 + z`. -/
noncomputable def absK (p : ℕ → Point) (k : ℕ) : ℝ := |oc p (k / 1024) (k / 32 % 32) (k % 32)|

theorem absK_enc (p : ℕ → Point) {x y z : ℕ} (hy : y < 32) (hz : z < 32) :
    absK p ((x * 32 + y) * 32 + z) = |oc p x y z| := by
  have h1 : ((x * 32 + y) * 32 + z) / 1024 = x := by omega
  have h2 : ((x * 32 + y) * 32 + z) / 32 % 32 = y := by omega
  have h3 : ((x * 32 + y) * 32 + z) % 32 = z := by omega
  simp only [absK, h1, h2, h3]

/-- **`absK` of the sorted key is the bracket of the codes** (any order). -/
theorem absK_key3 (p : ℕ → Point) {x y z : ℕ} (hx : x < 32) (hy : y < 32) (hz : z < 32) :
    absK p (key3 x y z) = |oc p x y z| := by
  simp only [key3]
  by_cases h1 : x < y
  · by_cases h2 : y < z
    · rw [if_pos h1, if_pos h2, absK_enc p hy hz]
    · by_cases h3 : x < z
      · rw [if_pos h1, if_neg h2, if_pos h3, absK_enc p hz hy]
        exact abs_oc_swap23 p x y z
      · rw [if_pos h1, if_neg h2, if_neg h3, absK_enc p hx hy]
        exact (abs_oc_swap12 p x z y).trans (abs_oc_swap23 p x y z)
  · by_cases h2 : x < z
    · rw [if_neg h1, if_pos h2, absK_enc p hx hz]
      exact abs_oc_swap12 p x y z
    · by_cases h3 : y < z
      · rw [if_neg h1, if_neg h2, if_pos h3, absK_enc p hz hx]
        exact (abs_oc_swap23 p y x z).trans (abs_oc_swap12 p x y z)
      · rw [if_neg h1, if_neg h2, if_neg h3, absK_enc p hy hx]
        exact ((abs_oc_swap12 p y z x).trans (abs_oc_swap23 p y x z)).trans (abs_oc_swap12 p x y z)

/-! ## One row of a biquadratic cut -/

theorem log_absK (p : ℕ → Point) {x y z : ℕ} (hx : x < 32) (hy : y < 32) (hz : z < 32) :
    Real.log (absK p (key3 x y z)) = Real.log |oc p x y z| := by rw [absK_key3 p hx hy hz]

/-- The inequality of one row: the minority product is strictly larger than the other one, in log form. -/
theorem row_log_lt (p : ℕ → Point) {a b c d e s mi o : ℕ} (hcodes : codesOk a b c d e = true) (hmi : mi < 3)
    (ho : o < 3) (hne : mi ≠ o) (h1 : termPos s mi ≠ termPos s ((mi + 1) % 3)) (h2 : termPos s mi ≠ termPos s ((mi + 2) % 3))
    (hs : ∀ (x y z : ℕ) (q : Bool), (x, y, z, q) ∈ trips a b c d e s → posB q (oc p x y z)) :
    Real.log (absK p (keyT ((⟨0, a, b, c, d, e, s, mi, o⟩ : Row).trip o).1)) +
        Real.log (absK p (keyT ((⟨0, a, b, c, d, e, s, mi, o⟩ : Row).trip o).2)) <
      Real.log (absK p (keyT ((⟨0, a, b, c, d, e, s, mi, o⟩ : Row).trip mi).1)) +
        Real.log (absK p (keyT ((⟨0, a, b, c, d, e, s, mi, o⟩ : Row).trip mi).2)) := by
  obtain ⟨ha, hb, hc, hd, he, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10⟩ := codesOk_iff hcodes
  have s0 := hs a b c (bit s 0) (by simp [trips])
  have s1 := hs a d e (bit s 1) (by simp [trips])
  have s2 := hs a b d (bit s 2) (by simp [trips])
  have s3 := hs a c e (bit s 3) (by simp [trips])
  have s4 := hs a b e (bit s 4) (by simp [trips])
  have s5 := hs a c d (bit s 5) (by simp [trips])
  have hgp := oc_gp p a b c d e
  set X0 := oc p a b c with hX0
  set X1 := oc p a d e with hX1
  set X2 := oc p a b d with hX2
  set X3 := oc p a c e with hX3
  set X4 := oc p a b e with hX4
  set X5 := oc p a c d with hX5
  have hP0 : posB (termPos s 0) (X0 * X1) := posB_mul s0 s1
  have hP1 : posB (termPos s 1) (-(X2 * X3)) := posB_neg (posB_mul s2 s3)
  have hP2 : posB (termPos s 2) (X4 * X5) := posB_mul s4 s5
  have hsum : X0 * X1 + -(X2 * X3) + X4 * X5 = 0 := by linarith
  -- logs of the absolute values of the three products
  have l0 : Real.log |X0 * X1| = Real.log (absK p (key3 a b c)) + Real.log (absK p (key3 a d e)) := by
    rw [log_absK p ha hb hc, log_absK p ha hd he, abs_mul,
      Real.log_mul (abs_ne_zero.2 s0.ne) (abs_ne_zero.2 s1.ne)]
  have l1 : Real.log |-(X2 * X3)| = Real.log (absK p (key3 a b d)) + Real.log (absK p (key3 a c e)) := by
    rw [abs_neg, log_absK p ha hb hd, log_absK p ha hc he, abs_mul,
      Real.log_mul (abs_ne_zero.2 s2.ne) (abs_ne_zero.2 s3.ne)]
  have l2 : Real.log |X4 * X5| = Real.log (absK p (key3 a b e)) + Real.log (absK p (key3 a c d)) := by
    rw [log_absK p ha hb he, log_absK p ha hc hd, abs_mul,
      Real.log_mul (abs_ne_zero.2 s4.ne) (abs_ne_zero.2 s5.ne)]
  interval_cases mi
  · -- minority 0
    obtain ⟨hmin, hmin'⟩ := three_min hP0 hP1 hP2 hsum h1 h2
    have lt1 := Real.log_lt_log (abs_pos.2 (by exact (posB_neg (posB_mul s2 s3)).ne)) hmin
    have lt2 := Real.log_lt_log (abs_pos.2 (by exact (posB_mul s4 s5).ne)) hmin'
    interval_cases o
    · exact absurd rfl hne
    · simp only [Row.trip, keyT]
      linarith [l0, l1, l2, lt1]
    · simp only [Row.trip, keyT]
      linarith [l0, l1, l2, lt2]
  · -- minority 1
    have hsum' : -(X2 * X3) + X4 * X5 + X0 * X1 = 0 := by linarith
    obtain ⟨hmin, hmin'⟩ := three_min hP1 hP2 hP0 hsum' h1 h2
    have lt1 := Real.log_lt_log (abs_pos.2 (by exact (posB_mul s4 s5).ne)) hmin
    have lt2 := Real.log_lt_log (abs_pos.2 (by exact (posB_mul s0 s1).ne)) hmin'
    interval_cases o
    · simp only [Row.trip, keyT]
      linarith [l0, l1, l2, lt2]
    · exact absurd rfl hne
    · simp only [Row.trip, keyT]
      linarith [l0, l1, l2, lt1]
  · -- minority 2
    have hsum' : X4 * X5 + X0 * X1 + -(X2 * X3) = 0 := by linarith
    obtain ⟨hmin, hmin'⟩ := three_min hP2 hP0 hP1 hsum' h1 h2
    have lt1 := Real.log_lt_log (abs_pos.2 (by exact (posB_mul s0 s1).ne)) hmin
    have lt2 := Real.log_lt_log (abs_pos.2 (by exact (posB_neg (posB_mul s2 s3)).ne)) hmin'
    interval_cases o
    · simp only [Row.trip, keyT]
      linarith [l0, l1, l2, lt1]
    · simp only [Row.trip, keyT]
      linarith [l0, l1, l2, lt2]
    · exact absurd rfl hne

/-! ## The cut clause of a real labelling -/

variable {T : Finset Point} {c : Point}

/-- The point of a code under a labelling. -/
noncomputable def pL (L : PolarLabelling 4 8 T c) (x : ℕ) : Point := L.P (lab x)

/-- The orientation of three distinct codes below 32 is nonzero. -/
theorem oc_pL_ne_zero (hgp : GeneralPosition T) (hc : c ∉ T) (L : PolarLabelling 4 8 T c) {x y z : ℕ} (hx : x < 32)
    (hy : y < 32) (hz : z < 32) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : oc (pL L) x y z ≠ 0 :=
  labelling_orient_ne_zero (m := 4) (t := 8) (by norm_num) hgp hc L (lab x) (lab y) (lab z) (lab_ptOk hx) (lab_ptOk hy)
    (lab_ptOk hz) ⟨fun e => hxy (lab_inj hx hy e), fun e => hxz (lab_inj hx hz e), fun e => hyz (lab_inj hy hz e)⟩

/-- The sign bit of three codes is the sign of their orientation. -/
theorem posB_of_chi (hgp : GeneralPosition T) (hc : c ∉ T) (L : PolarLabelling 4 8 T c) {x y z : ℕ} {s : Bool}
    (hx : x < 32) (hy : y < 32) (hz : z < 32) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (h : L.chi (lab x) (lab y) (lab z) = s) : posB s (oc (pL L) x y z) := by
  have hne := oc_pL_ne_zero hgp hc L hx hy hz hxy hxz hyz
  have hchi : L.chi (lab x) (lab y) (lab z) = decide (0 < oc (pL L) x y z) := rfl
  rw [hchi] at h
  cases s
  · refine ⟨fun h' => by simp at h', fun _ => ?_⟩
    have h2 : ¬ 0 < oc (pL L) x y z := by simpa using h
    exact lt_of_le_of_ne (not_lt.1 h2) hne
  · refine ⟨fun _ => by simpa using h, fun h' => by simp at h'⟩

/-- **Every clause of a valid cut has a true literal for every real labelling** (with `M` the model of the labelling). -/
theorem cut_clause_holds (hgp : GeneralPosition T) (hc : c ∉ T) (L : PolarLabelling 4 8 T c) (M : Model 4 7 8)
    (hM : M.chi = L.chi) {C : Cut} (hC : C.ok = true) : ∃ l ∈ C.clause, CodeLitHolds M.τc l := by
  by_contra hno
  push_neg at hno
  -- every listed sign is a real orientation sign
  have hsign : ∀ (x y z : ℕ) (s : Bool), (x, y, z, s) ∈ C.trips → posB s (oc (pL L) x y z) := by
    intro x y z s hmem
    obtain ⟨hx, hy, hz, hxy, hxz, hyz⟩ := trips_ok hC hmem
    have h1 := chi_of_clause_false M hC hno hmem
    rw [hM] at h1
    exact posB_of_chi hgp hc L hx hy hz hxy hxz hyz h1
  cases C with
  | gp a b c' d e s =>
    simp only [Cut.ok, gpOk, Bool.and_eq_true] at hC
    obtain ⟨⟨hcodes, hq1⟩, hq2⟩ := hC
    have s0 := hsign a b c' (bit s 0) (by simp [Cut.trips, trips])
    have s1 := hsign a d e (bit s 1) (by simp [Cut.trips, trips])
    have s2 := hsign a b d (bit s 2) (by simp [Cut.trips, trips])
    have s3 := hsign a c' e (bit s 3) (by simp [Cut.trips, trips])
    have s4 := hsign a b e (bit s 4) (by simp [Cut.trips, trips])
    have s5 := hsign a c' d (bit s 5) (by simp [Cut.trips, trips])
    have hP0 : posB (termPos s 0) (oc (pL L) a b c' * oc (pL L) a d e) := posB_mul s0 s1
    have hP1 : posB (termPos s 1) (-(oc (pL L) a b d * oc (pL L) a c' e)) := posB_neg (posB_mul s2 s3)
    have hP2 : posB (termPos s 2) (oc (pL L) a b e * oc (pL L) a c' d) := posB_mul s4 s5
    have hsum : oc (pL L) a b c' * oc (pL L) a d e + -(oc (pL L) a b d * oc (pL L) a c' e) +
        oc (pL L) a b e * oc (pL L) a c' d = 0 := by linarith [oc_gp (pL L) a b c' d e]
    have e01 : termPos s 0 = termPos s 1 := by simpa using hq1
    have e12 : termPos s 1 = termPos s 2 := by simpa using hq2
    rw [e01] at hP0
    rw [e12] at hP0 hP1
    exact three_same hP0 hP1 hP2 hsum
  | bq rows =>
    simp only [Cut.ok, bqOk, Bool.and_eq_true, List.all_eq_true, bne_iff_ne, ne_eq] at hC
    obtain ⟨⟨hne, hrows⟩, hcancel⟩ := hC
    refine bq_false (g := fun k => Real.log (absK (pL L) k)) hne ?_ ?_
    · intro e he
      simpa using hcancel e he
    · intro r hr
      have hro := hrows r hr
      simp only [Row.ok, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq] at hro
      obtain ⟨⟨⟨⟨⟨⟨hcodes, hw⟩, hmi⟩, ho⟩, hmo⟩, h1⟩, h2⟩ := hro
      have hlt := row_log_lt (pL L) (mi := r.mi) (o := r.o) hcodes hmi ho hmo (by simpa using h1) (by simpa using h2)
        (fun x y z q hq => hsign x y z q (by
          simp only [Cut.trips, List.mem_flatMap]
          exact ⟨r, hr, hq⟩))
      have hpos : (0 : ℝ) < (r.w : ℝ) := by exact_mod_cast hw
      have htrip : ∀ i, (⟨0, r.a, r.b, r.c, r.d, r.e, r.s, r.mi, r.o⟩ : Row).trip i = r.trip i := fun i => rfl
      simp only [htrip] at hlt
      simp only [rowVal]
      exact mul_pos hpos (by linarith)

end EncB.Cut4
