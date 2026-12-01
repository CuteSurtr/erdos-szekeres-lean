import RotInterval.Sharp

/-!
# The explicit 12-point example for `k = 3`

The note gives, in the basis `e₁ = (1, 0)`, `e₂ = (-1/2, √3/2)` (the rotation of `e₁` by `2π/3`), the four
generators `(100, 0), (100, 100), (80, 40), (35, 70)`.  This file treats that set divided by `100`: it is
the configuration of `Sharp.lean` with `k = 3`, `r = 2√3/5`, `s = 7√3/20`.
-/

namespace ErdosSzekeres.RotationInterval

/-- The integer coordinates in the basis `e₁, e₂`, by angle: the four generators (positions `0, 2, 1, 3`)
and their images under the rotation `(u, v) ↦ (-v, u - v)`. -/
def exUV : Fin 12 → ℤ × ℤ := ![(100, 0), (80, 40), (100, 100), (35, 70), (0, 100), (-40, 40), (-100, 0),
  (-70, -35), (-100, -100), (-40, -80), (0, -100), (35, -35)]

/-- The point `(u e₁ + v e₂) / 100`. -/
noncomputable def exPoint (p : ℤ × ℤ) : Point :=
  ![((p.1 : ℝ) - (p.2 : ℝ) / 2) / 100, Real.sqrt 3 / 2 * (p.2 : ℝ) / 100]

/-- The twelve points. -/
noncomputable def exPts : Finset Point := Finset.univ.image fun n : Fin 12 => exPoint (exUV n)

/-- The integer determinant in the basis `e₁, e₂`. -/
def detZ (p q r : ℤ × ℤ) : ℤ := (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)

theorem orient_exPoint (p q r : ℤ × ℤ) :
    orient (exPoint p) (exPoint q) (exPoint r) = Real.sqrt 3 / 20000 * (detZ p q r : ℝ) := by
  simp only [orient, exPoint, detZ, Matrix.cons_val_zero, Matrix.cons_val_one]
  push_cast
  ring

/-- All 220 determinants are nonzero (checked for all ordered triples by the kernel). -/
theorem detZ_ne_zero : ∀ a b c : Fin 12, a ≠ b → a ≠ c → b ≠ c →
    detZ (exUV a) (exUV b) (exUV c) ≠ 0 := by
  decide

theorem exPts_generalPosition : GeneralPosition exPts := by
  rw [generalPosition_iff_orient_ne_zero]
  intro p hp q hq r hr hpq hpr hqr
  obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hp
  obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 hq
  obtain ⟨c, -, rfl⟩ := Finset.mem_image.1 hr
  rw [orient_exPoint]
  have h3 : Real.sqrt 3 ≠ 0 := by positivity
  have hd := detZ_ne_zero a b c (fun h => hpq (by rw [h])) (fun h => hpr (by rw [h]))
    (fun h => hqr (by rw [h]))
  refine mul_ne_zero (div_ne_zero h3 (by norm_num)) ?_
  exact_mod_cast hd

theorem qa_three : qa 3 = Real.pi / 6 := by
  unfold qa
  push_cast
  norm_num

/-- The radii of the example. -/
theorem good_example : Good 3 (2 * Real.sqrt 3 / 5) (7 * Real.sqrt 3 / 20) := by
  have h3 : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)
  have hpos : 0 < Real.sqrt 3 := by positivity
  have hlt : Real.sqrt 3 < 2 := by nlinarith
  have c1 : Real.cos (qa 3) = Real.sqrt 3 / 2 := by rw [qa_three, Real.cos_pi_div_six]
  have s1 : Real.sin (qa 3) = 1 / 2 := by rw [qa_three, Real.sin_pi_div_six]
  have c2 : Real.cos (2 * qa 3) = 1 / 2 := by
    rw [qa_three, show 2 * (Real.pi / 6) = Real.pi / 3 by ring, Real.cos_pi_div_three]
  have s2 : Real.sin (2 * qa 3) = Real.sqrt 3 / 2 := by
    rw [qa_three, show 2 * (Real.pi / 6) = Real.pi / 3 by ring, Real.sin_pi_div_three]
  have s3 : Real.sin (3 * qa 3) = 1 := by
    rw [qa_three, show 3 * (Real.pi / 6) = Real.pi / 2 by ring, Real.sin_pi_div_two]
  refine ⟨by positivity, by positivity, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [c1]
    linarith
  · rw [c1]
    linarith
  · rw [c1, c2]
    nlinarith
  · rw [c2]
    linarith
  · rw [s1, s2, s3]
    nlinarith
  · linarith
  · rw [c2]
    norm_num

/-- One point of the configuration in coordinates. -/
theorem pt_val {r s : ℝ} (n : ℕ) {C S : ℝ} (hC : Real.cos ((n : ℝ) * (Real.pi / 6)) = C)
    (hS : Real.sin ((n : ℝ) * (Real.pi / 6)) = S) (u v : ℤ) {ρ : ℝ} (hρ : rad r s n = ρ)
    (h1 : ρ * C = ((u : ℝ) - (v : ℝ) / 2) / 100) (h2 : ρ * S = Real.sqrt 3 / 2 * (v : ℝ) / 100) :
    pt 3 r s n = exPoint (u, v) := by
  unfold pt ray exPoint polar
  rw [qa_three, hC, hS, hρ, h1, h2]
  funext i
  fin_cases i
  · simp
  · simp

/-- The points of the configuration are the twelve explicit points. -/
theorem pt_eq_exPoint (n : Fin 12) :
    pt 3 (2 * Real.sqrt 3 / 5) (7 * Real.sqrt 3 / 20) (n : ℕ) = exPoint (exUV n) := by
  have h3 : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)
  have c6 := Real.cos_pi_div_six
  have s6 := Real.sin_pi_div_six
  have c3 := Real.cos_pi_div_three
  have s3 := Real.sin_pi_div_three
  have e0 : ((0 : ℕ) : ℝ) * (Real.pi / 6) = 0 := by push_cast; ring
  have e1 : ((1 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi / 6 := by push_cast; ring
  have e2 : ((2 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi / 3 := by push_cast; ring
  have e3 : ((3 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi / 2 := by push_cast; ring
  have e4 : ((4 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi - Real.pi / 3 := by push_cast; ring
  have e5 : ((5 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi - Real.pi / 6 := by push_cast; ring
  have e6 : ((6 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi := by push_cast; ring
  have e7 : ((7 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi / 6 + Real.pi := by push_cast; ring
  have e8 : ((8 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi / 3 + Real.pi := by push_cast; ring
  have e9 : ((9 : ℕ) : ℝ) * (Real.pi / 6) = Real.pi / 2 + Real.pi := by push_cast; ring
  have e10 : ((10 : ℕ) : ℝ) * (Real.pi / 6) = 2 * Real.pi - Real.pi / 3 := by push_cast; ring
  have e11 : ((11 : ℕ) : ℝ) * (Real.pi / 6) = 2 * Real.pi - Real.pi / 6 := by push_cast; ring
  fin_cases n
  · exact pt_val 0 (C := 1) (S := 0) (by rw [e0, Real.cos_zero]) (by rw [e0, Real.sin_zero]) 100 0
      (rad_zero _ _ 0) (by push_cast; norm_num) (by push_cast; ring)
  · exact pt_val 1 (C := Real.sqrt 3 / 2) (S := 1 / 2) (by rw [e1, c6]) (by rw [e1, s6]) 80 40
      (rad_one _ _ 0) (by push_cast; linear_combination (1 / 5) * h3) (by push_cast; ring)
  · exact pt_val 2 (C := 1 / 2) (S := Real.sqrt 3 / 2) (by rw [e2, c3]) (by rw [e2, s3]) 100 100
      (rad_two _ _ 0) (by push_cast; norm_num) (by push_cast; ring)
  · exact pt_val 3 (C := 0) (S := 1) (by rw [e3, Real.cos_pi_div_two])
      (by rw [e3, Real.sin_pi_div_two]) 35 70 (rad_three _ _ 0) (by push_cast; ring)
      (by push_cast; ring)
  · exact pt_val 4 (C := -(1 / 2)) (S := Real.sqrt 3 / 2) (by rw [e4, Real.cos_pi_sub, c3])
      (by rw [e4, Real.sin_pi_sub, s3]) 0 100 (rad_zero _ _ 1) (by push_cast; norm_num)
      (by push_cast; ring)
  · exact pt_val 5 (C := -(Real.sqrt 3 / 2)) (S := 1 / 2) (by rw [e5, Real.cos_pi_sub, c6])
      (by rw [e5, Real.sin_pi_sub, s6]) (-40) 40 (rad_one _ _ 1)
      (by push_cast; linear_combination (-1 / 5) * h3) (by push_cast; ring)
  · exact pt_val 6 (C := -1) (S := 0) (by rw [e6, Real.cos_pi]) (by rw [e6, Real.sin_pi]) (-100) 0
      (rad_two _ _ 1) (by push_cast; norm_num) (by push_cast; ring)
  · exact pt_val 7 (C := -(Real.sqrt 3 / 2)) (S := -(1 / 2)) (by rw [e7, Real.cos_add_pi, c6])
      (by rw [e7, Real.sin_add_pi, s6]) (-70) (-35) (rad_three _ _ 1)
      (by push_cast; linear_combination (-7 / 40) * h3) (by push_cast; ring)
  · exact pt_val 8 (C := -(1 / 2)) (S := -(Real.sqrt 3 / 2)) (by rw [e8, Real.cos_add_pi, c3])
      (by rw [e8, Real.sin_add_pi, s3]) (-100) (-100) (rad_zero _ _ 2) (by push_cast; norm_num)
      (by push_cast; ring)
  · exact pt_val 9 (C := 0) (S := -1) (by rw [e9, Real.cos_add_pi, Real.cos_pi_div_two, neg_zero])
      (by rw [e9, Real.sin_add_pi, Real.sin_pi_div_two]) (-40) (-80) (rad_one _ _ 2)
      (by push_cast; ring) (by push_cast; ring)
  · exact pt_val 10 (C := 1 / 2) (S := -(Real.sqrt 3 / 2)) (by rw [e10, Real.cos_two_pi_sub, c3])
      (by rw [e10, Real.sin_two_pi_sub, s3]) 0 (-100) (rad_two _ _ 2) (by push_cast; norm_num)
      (by push_cast; ring)
  · exact pt_val 11 (C := Real.sqrt 3 / 2) (S := -(1 / 2)) (by rw [e11, Real.cos_two_pi_sub, c6])
      (by rw [e11, Real.sin_two_pi_sub, s6]) 35 (-35) (rad_three _ _ 2)
      (by push_cast; linear_combination (7 / 40) * h3) (by push_cast; ring)

theorem config_eq_exPts : config 3 (2 * Real.sqrt 3 / 5) (7 * Real.sqrt 3 / 20) = exPts := by
  ext p
  rw [mem_config (by norm_num)]
  unfold exPts
  rw [Finset.mem_image]
  constructor
  · rintro ⟨n, hn, rfl⟩
    exact ⟨⟨n, hn⟩, Finset.mem_univ _, (pt_eq_exPoint ⟨n, hn⟩).symm⟩
  · rintro ⟨n, -, rfl⟩
    exact ⟨n, n.2, (pt_eq_exPoint n).symm⟩

/-- **The explicit example for `k = 3`.** The twelve points are in general position and invariant under
the rotation by `2π/3` about the origin; their four orbits have a whole-orbit closure that is not
representable by intervals; they contain a convex heptagon but no convex octagon. -/
theorem explicit_example : exPts.card = 12 ∧ GeneralPosition exPts ∧
    Invariant (rotAbout 0 (2 * Real.pi / 3)) exPts ∧ (orbits 0 3 exPts).card = 4 ∧
    ¬ RepresentableByIntervals (orbits 0 3 exPts) ∧ ¬ IntervalRepresentable (orbits 0 3 exPts) ∧
    HasConvexNGon 7 exPts ∧ ¬ HasConvexNGon 8 exPts := by
  obtain ⟨h1, h2, h3, h4, h5, h6, -, h8⟩ := config_properties (k := 3) (by norm_num) good_example
  rw [config_eq_exPts] at h1 h2 h3 h4 h5 h6 h8
  have e : 2 * Real.pi / ((3 : ℕ) : ℝ) = 2 * Real.pi / 3 := by norm_num
  rw [e] at h2
  exact ⟨h1, exPts_generalPosition, h2, h3, h4, h5, h6, h8⟩

end ErdosSzekeres.RotationInterval
