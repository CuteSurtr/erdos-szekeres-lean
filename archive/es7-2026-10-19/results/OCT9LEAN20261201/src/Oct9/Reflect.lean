import ES8Geo.Labelling
import ES8Geo.ModelOfLabelling

/-!
# The reflected configuration

The reflection in the line through `c` with direction `φ` sends the vertex of phase `ψ` to the phase `2π/8 - ψ`.
-/

namespace Oct9
open ErdosSzekeres ErdosSzekeres.LayerLemma EncB.Geo

/-- The reflection, in coordinates. -/
noncomputable def rf (c : Point) (φ : ℝ) (p : Point) : Point :=
  ![c 0 + (Real.cos (2 * φ) * (p 0 - c 0) + Real.sin (2 * φ) * (p 1 - c 1)), c 1 + (Real.sin (2 * φ) * (p 0 - c 0) - Real.cos (2 * φ) * (p 1 - c 1))]

/-- The same as an affine map. -/
noncomputable def rfA (c : Point) (φ : ℝ) : Point →ᵃ[ℝ] Point where
  toFun := rf c φ
  linear := Matrix.toLin' !![Real.cos (2 * φ), Real.sin (2 * φ); Real.sin (2 * φ), -Real.cos (2 * φ)]
  map_vadd' p v := by
    ext i
    fin_cases i <;> simp [rf, dotProduct, Fin.sum_univ_two, Matrix.toLin'_apply] <;> ring

theorem rfA_apply (c : Point) (φ : ℝ) (p : Point) : rfA c φ p = rf c φ p := rfl

theorem rf_rf (c : Point) (φ : ℝ) (p : Point) : rf c φ (rf c φ p) = p := by
  have h := Real.sin_sq_add_cos_sq (2 * φ)
  ext i
  fin_cases i
  · simp only [rf, Matrix.cons_val_zero, Matrix.cons_val_one, Fin.zero_eta, Fin.isValue]
    linear_combination (p 0 - c 0) * h
  · simp only [rf, Matrix.cons_val_zero, Matrix.cons_val_one, Fin.mk_one, Fin.isValue]
    linear_combination (p 1 - c 1) * h

theorem rf_injective (c : Point) (φ : ℝ) : Function.Injective (rf c φ) := Function.LeftInverse.injective (rf_rf c φ)

theorem rf_centre (c : Point) (φ : ℝ) : rf c φ c = c := by
  ext i
  fin_cases i <;> simp [rf]

/-- The reflection reverses angles from the direction `φ`. -/
theorem rf_polar (c : Point) (φ r θ : ℝ) : rf c φ (polar c r (φ + θ)) = polar c r (φ - θ) := by
  have e1 : Real.cos (φ - θ) = Real.cos (2 * φ) * Real.cos (φ + θ) + Real.sin (2 * φ) * Real.sin (φ + θ) := by rw [← Real.cos_sub]; ring_nf
  have e2 : Real.sin (φ - θ) = Real.sin (2 * φ) * Real.cos (φ + θ) - Real.cos (2 * φ) * Real.sin (φ + θ) := by rw [← Real.sin_sub]; ring_nf
  ext i
  fin_cases i
  · simp only [rf, polar, Matrix.cons_val_zero, Matrix.cons_val_one, Fin.zero_eta, Fin.isValue]
    rw [e1]; ring
  · simp only [rf, polar, Matrix.cons_val_zero, Matrix.cons_val_one, Fin.mk_one, Fin.isValue]
    rw [e2]; ring

theorem orient_rf (c : Point) (φ : ℝ) (x y z : Point) : orient (rf c φ x) (rf c φ y) (rf c φ z) = -orient x y z := by
  have h := Real.sin_sq_add_cos_sq (2 * φ)
  simp only [orient, rf, Matrix.cons_val_zero, Matrix.cons_val_one]
  linear_combination (-((y 0 - x 0) * (z 1 - x 1) - (y 1 - x 1) * (z 0 - x 0))) * h

theorem gp_rf {S : Finset Point} (c : Point) (φ : ℝ) (hgp : GeneralPosition S) : GeneralPosition (S.image (rf c φ)) := by
  classical
  rw [generalPosition_iff_orient_ne_zero] at hgp ⊢
  intro x hx y hy z hz hxy hxz hyz
  obtain ⟨x', hx', rfl⟩ := Finset.mem_image.1 hx
  obtain ⟨y', hy', rfl⟩ := Finset.mem_image.1 hy
  obtain ⟨z', hz', rfl⟩ := Finset.mem_image.1 hz
  rw [orient_rf]
  exact neg_ne_zero.2 (hgp x' hx' y' hy' z' hz' (fun h => hxy (congrArg _ h)) (fun h => hxz (congrArg _ h)) (fun h => hyz (congrArg _ h)))

/-- An injective affine map preserves convex position. -/
theorem convexPosition_image {s : Finset Point} (hs : ConvexPosition s) (f : Point →ᵃ[ℝ] Point) (hf : Function.Injective f) : ConvexPosition (s.image f) := by
  classical
  unfold ConvexPosition at hs ⊢
  rw [convexIndependent_set_iff_notMem_convexHull_diff] at hs ⊢
  intro p hp hmem
  rw [Finset.coe_image] at hp hmem
  obtain ⟨q, hq, rfl⟩ := hp
  have hset : (f '' (s : Set Point)) \ {f q} = f '' ((s : Set Point) \ {q}) := by rw [Set.image_diff hf, Set.image_singleton]
  rw [hset, ← AffineMap.image_convexHull] at hmem
  obtain ⟨r, hr, hrq⟩ := hmem
  rw [hf hrq] at hr
  exact hs q hq hr

theorem ngon_rf {n : ℕ} {S : Finset Point} (c : Point) (φ : ℝ) (h : HasConvexNGon n S) : HasConvexNGon n (S.image (rf c φ)) := by
  classical
  obtain ⟨U, hUS, hUcard, hU⟩ := h
  exact ⟨U.image (rf c φ), Finset.image_subset_image hUS, by rw [Finset.card_image_of_injective _ (rf_injective c φ), hUcard], convexPosition_image hU (rfA c φ) (rf_injective c φ)⟩

theorem image_image (c : Point) (φ : ℝ) (S : Finset Point) : (S.image (rf c φ)).image (rf c φ) = S := by
  classical
  rw [Finset.image_image]
  have : (rf c φ ∘ rf c φ) = id := funext fun p => rf_rf c φ p
  rw [this, Finset.image_id]

/-! ## Layers -/

theorem hullVerts_rf (c : Point) (φ : ℝ) (S : Finset Point) : hullVerts (S.image (rf c φ)) = (hullVerts S).image (rf c φ) := by
  classical
  have hf := rf_injective c φ
  have key : ∀ x, rf c φ x ∈ convexHull ℝ (((S.image (rf c φ) : Finset Point) : Set Point) \ {rf c φ x}) ↔ x ∈ convexHull ℝ ((S : Set Point) \ {x}) := by
    intro x
    rw [Finset.coe_image]
    have hset : (rf c φ '' (S : Set Point)) \ {rf c φ x} = (rfA c φ) '' ((S : Set Point) \ {x}) := by
      rw [show ((rfA c φ : Point →ᵃ[ℝ] Point) : Point → Point) = rf c φ from rfl, Set.image_diff hf, Set.image_singleton]
    rw [hset, ← AffineMap.image_convexHull]
    constructor
    · rintro ⟨y, hy, hyx⟩
      rwa [hf hyx] at hy
    · exact fun h => ⟨x, h, rfl⟩
  ext y
  rw [mem_hullVerts]
  constructor
  · rintro ⟨hy, hn⟩
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
    exact Finset.mem_image.2 ⟨x, mem_hullVerts.2 ⟨hx, fun h => hn ((key x).2 h)⟩, rfl⟩
  · intro h
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 h
    obtain ⟨hx1, hx2⟩ := mem_hullVerts.1 hx
    exact ⟨Finset.mem_image_of_mem _ hx1, fun h => hx2 ((key x).1 h)⟩

theorem peel_rf (c : Point) (φ : ℝ) (S : Finset Point) : ∀ n, peel (S.image (rf c φ)) n = (peel S n).image (rf c φ)
  | 0 => rfl
  | n + 1 => by
    classical
    rw [peel_succ, peel_succ, peel_rf c φ S n, hullVerts_rf, Finset.image_sdiff _ _ (rf_injective c φ)]

/-! ## Invariance -/

theorem rotAbout_rf (c : Point) (φ α : ℝ) (p : Point) : rotAbout c α (rf c φ p) = rf c φ (rotAbout c (-α) p) := by
  ext i
  fin_cases i
  · simp only [rf, rotAbout, Matrix.cons_val_zero, Matrix.cons_val_one, Fin.zero_eta, Fin.isValue, Real.cos_neg, Real.sin_neg]
    ring
  · simp only [rf, rotAbout, Matrix.cons_val_zero, Matrix.cons_val_one, Fin.mk_one, Fin.isValue, Real.cos_neg, Real.sin_neg]
    ring

theorem rot_neg {S : Finset Point} {c : Point} (h : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) S) {p : Point} (hp : p ∈ S) : rotAbout c (-(2 * Real.pi / (8 : ℕ))) p ∈ S := by
  have h7 := iterate_mem h hp 7
  rw [rotAbout_iterate] at h7
  have e : ((7 : ℕ) : ℝ) * (2 * Real.pi / (8 : ℕ)) = -(2 * Real.pi / (8 : ℕ)) + 2 * Real.pi := by push_cast; ring
  rw [e] at h7
  have e2 : rotAbout c (-(2 * Real.pi / (8 : ℕ)) + 2 * Real.pi) p = rotAbout c (-(2 * Real.pi / (8 : ℕ))) p := by
    simp only [rotAbout, Real.cos_add_two_pi, Real.sin_add_two_pi]
  rwa [e2] at h7

theorem invariant_rf {S : Finset Point} {c : Point} (φ : ℝ) (h : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) S) : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) (S.image (rf c φ)) := by
  classical
  intro p hp
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
  rw [rotAbout_rf]
  exact Finset.mem_image_of_mem _ (rot_neg h hq)

/-! ## The labelling -/

/-- **The reflected labelling.** -/
noncomputable def reflect {T : Finset Point} {c : Point} (L : PolarLabelling 8 16 T c) : PolarLabelling 8 16 (T.image (rf c L.φ)) c where
  r := L.r
  ψ i := if i = 0 then 0 else 2 * Real.pi / (8 : ℕ) - L.ψ i
  φ := L.φ
  r_pos := L.r_pos
  r_anti := L.r_anti
  ψ_zero := if_pos rfl
  ψ_pos i h0 h := by
    rw [if_neg h0.ne']
    have := L.ψ_lt i h
    linarith
  ψ_lt i h := by
    split
    · have := Real.pi_pos
      positivity
    · next h0 =>
      have := L.ψ_pos i (Nat.pos_of_ne_zero h0) h
      linarith
  ψ_inj i j hi hj h := by
    split_ifs at h with h1 h2 h2
    · rw [h1, h2]
    · have := L.ψ_lt j hj
      linarith
    · have := L.ψ_lt i hi
      linarith
    · exact L.ψ_inj i j hi hj (by linarith)
  mem_layer i k hi := by
    classical
    rw [peel_rf, hullVerts_rf]
    have hz := fun z : ℤ => Lab.mem_int (m := 8) (by norm_num) (H := hullVerts (peel T i)) (c := c) (R := L.r i) (θ := L.φ + L.ψ i) (fun k => L.mem_layer i k hi) z
    by_cases h0 : i = 0
    · subst h0
      rw [if_pos rfl]
      refine Finset.mem_image.2 ⟨_, hz (-(k : ℤ)), ?_⟩
      rw [L.ψ_zero, add_zero, rf_polar]
      congr 1
      push_cast
      ring
    · rw [if_neg h0]
      refine Finset.mem_image.2 ⟨_, hz (-((k : ℤ) + 1)), ?_⟩
      rw [add_assoc, rf_polar]
      congr 1
      push_cast
      ring

theorem reflect_ψ {T : Finset Point} {c : Point} (L : PolarLabelling 8 16 T c) {i : ℕ} (h : i ≠ 0) : (reflect L).ψ i = 2 * Real.pi / (8 : ℕ) - L.ψ i := if_neg h

end Oct9
