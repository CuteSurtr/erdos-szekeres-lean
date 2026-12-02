import GeoAng.Convex

/-!
# Polygons of an angular configuration

* `Cycle.hasConvexNGon`: a closed chain around the centre is a convex polygon.
* `window_polygon`: a far chain and a near chain with common ends in an open half-turn form a convex polygon.
-/

namespace Ang.Geo
open ErdosSzekeres Real HT.Geo
open ErdosSzekeres.Omission

namespace Conf
variable {n t m : ℕ} (C : Conf n t m)

/-- **A closed chain around the centre is a convex polygon.** -/
theorem Cycle.hasConvexNGon {x : ℕ → ℤ} {k : ℕ} (h : C.Cycle x k)
    (hgp : ∀ i j, i + 1 < j → j < i + k → orient (C.P (x i)) (C.P (x (i + 1))) (C.P (x j)) ≠ 0)
    {S : Finset Point} (hS : ∀ i, C.P (x i) ∈ S) : HasConvexNGon k S := by
  classical
  have hk3 := h.k3
  have hper : ∀ i, C.P (x (i + k)) = C.P (x i) := fun i => by rw [h.per, C.P_add_n]
  have hne : ∀ i j : ℕ, i < j → j < i + k → C.P (x i) ≠ C.P (x j) := by
    intro i j hij hj he
    rcases Nat.lt_or_ge (i + 1) j with h1 | h1
    · apply hgp i j h1 hj
      rw [← he]
      unfold orient; ring
    · have : j = i + 1 := by omega
      subst this
      have h0 : br (C.P (x i)) (C.P (x i)) = 0 := by unfold br; ring
      have := h.gap i
      rw [← he, h0] at this
      exact lt_irrefl _ this
  have hinj : Function.Injective (fun i : Fin k => C.P (x i)) := by
    intro i j he
    by_contra hij
    rcases lt_or_gt_of_ne (fun h' => hij (Fin.ext h') : i.val ≠ j.val) with hlt | hlt
    · exact hne i j hlt (by omega) he
    · exact hne j i hlt (by omega) he.symm
  refine ⟨Finset.univ.image (fun i : Fin k => C.P (x i)), ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hp
    exact hS i
  · rw [Finset.card_image_of_injective _ hinj, Finset.card_univ, Fintype.card_fin]
  · apply Suk.convexPosition_of_strict_supports
    intro p hp
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hp
    have hi := i.isLt
    set prev := C.P (x (i + k - 1)) with hprev
    set next := C.P (x (i + k + 1)) with hnext
    have hpi : C.P (x (i + k)) = C.P (x i) := hper i
    refine ⟨C.P (x i) + next - prev, ?_⟩
    intro r hr hrp
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hr
    have hj := j.isLt
    rw [Suk.orient_support_sum]
    have hji : j.val ≠ i.val := fun he => hrp (by simp only [he])
    -- a representative of `j` after `i + k`
    obtain ⟨j', hj'1, hj'2, hj'⟩ : ∃ j', i + k < j' ∧ j' < i + k + k ∧ C.P (x j') = C.P (x j) := by
      rcases Nat.lt_or_ge i.val j.val with hlt | hge
      · exact ⟨j + k, by omega, by omega, hper j⟩
      · exact ⟨j + k + k, by omega, by omega, by rw [hper, hper]⟩
    rw [← hj']
    have t1 : 0 ≤ orient prev (C.P (x i)) (C.P (x j')) ∧ (j' ≠ i + k + k - 1 → 0 < orient prev (C.P (x i)) (C.P (x j'))) := by
      by_cases hl : j' = i + k + k - 1
      · refine ⟨?_, fun h' => absurd hl h'⟩
        have : C.P (x j') = prev := by
          rw [hl, show i + k + k - 1 = i + k - 1 + k by omega, hper]
        rw [this]
        have : orient prev (C.P (x i)) prev = 0 := by unfold orient; ring
        exact this.ge
      · have := h.edge_support C hgp (i + k - 1) j' (by omega) (by omega)
        rw [show i + k - 1 + 1 = i + k by omega, hpi] at this
        exact ⟨this.le, fun _ => this⟩
    have t2 : 0 ≤ orient (C.P (x i)) next (C.P (x j')) ∧ (j' ≠ i + k + 1 → 0 < orient (C.P (x i)) next (C.P (x j'))) := by
      by_cases hl : j' = i + k + 1
      · refine ⟨?_, fun h' => absurd hl h'⟩
        rw [hl, ← hnext]
        have : orient (C.P (x i)) next next = 0 := by unfold orient; ring
        exact this.ge
      · have := h.edge_support C hgp (i + k) j' (by omega) (by omega)
        rw [hpi] at this
        exact ⟨this.le, fun _ => this⟩
    by_cases hl : j' = i + k + 1
    · exact add_pos_of_pos_of_nonneg (t1.2 (by omega)) t2.1
    · exact add_pos_of_nonneg_of_pos t1.1 (t2.2 hl)

/-- The points of a window after rotating its middle direction to the positive axis. -/
noncomputable def winPt (a z i : ℕ) : Point :=
  pol (C.r (a + i : ℕ)) (C.θ (a + i : ℕ) - (C.θ a + C.θ (a + z : ℕ)) / 2)

theorem orient_winPt (a z i j l : ℕ) :
    orient (C.winPt a z i) (C.winPt a z j) (C.winPt a z l) =
      orient (C.P (a + i : ℕ)) (C.P (a + j : ℕ)) (C.P (a + l : ℕ)) := by
  rw [orient_eq, orient_eq]
  simp only [winPt, P, br_pol, sub_sub_sub_cancel_right]

theorem winPt_fst_pos {a z i : ℕ} (hz : C.θ (a + z : ℕ) - C.θ a < π) (hi : i ≤ z) : 0 < C.winPt a z i 0 := by
  rw [winPt, pol_fst]
  refine mul_pos (C.rpos _) (cos_pos_of_mem_Ioo ⟨?_, ?_⟩)
  · have : C.θ a ≤ C.θ (a + i : ℕ) := C.mono.monotone (by push_cast; omega)
    linarith
  · have : C.θ (a + i : ℕ) ≤ C.θ (a + z : ℕ) := C.mono.monotone (by push_cast; omega)
    linarith

theorem winPt_tan {a z i : ℕ} (hz : C.θ (a + z : ℕ) - C.θ a < π) (hi : i ≤ z) :
    C.winPt a z i 1 / C.winPt a z i 0 = tan (C.θ (a + i : ℕ) - (C.θ a + C.θ (a + z : ℕ)) / 2) := by
  have h := C.winPt_fst_pos hz hi
  rw [winPt, pol_fst] at h
  rw [winPt, pol_fst, pol_snd, tan_eq_sin_div_cos, mul_div_mul_left _ _ (C.rpos _).ne']

/-- Labels of a window are distinct. -/
theorem orient_win_ne {a z i j l : ℕ} (hz : z < n) (hij : i < j) (hjl : j < l) (hl : l ≤ z) :
    orient (C.P (a + i : ℕ)) (C.P (a + j : ℕ)) (C.P (a + l : ℕ)) ≠ 0 := by
  have hn := C.npos
  have key : ∀ {x y : ℕ}, x < y → y < n → (a + x) % n ≠ (a + y) % n := by
    intro x y hxy hy he
    have h1 := Nat.mod_add_div (a + x) n
    have h2 := Nat.mod_add_div (a + y) n
    rw [he] at h1
    rcases Nat.lt_trichotomy ((a + x) / n) ((a + y) / n) with hlt | heq | hgt
    · have := Nat.mul_le_mul_left n (Nat.succ_le_of_lt hlt)
      rw [Nat.mul_succ] at this
      omega
    · rw [heq] at h1; omega
    · have := Nat.mul_le_mul_left n (Nat.succ_le_of_lt hgt)
      rw [Nat.mul_succ] at this
      omega
  have h := C.gp' (Nat.mod_lt (a + i) hn) (Nat.mod_lt (a + j) hn) (Nat.mod_lt (a + l) hn) (key hij (by omega))
    (key (hij.trans hjl) (by omega)) (key hjl (by omega))
  rwa [C.P_mod, C.P_mod, C.P_mod] at h

/-- The sorted configuration of a window: the projections of its points. -/
noncomputable def winCfg {a z : ℕ} (hzn : z < n) (hz : C.θ (a + z : ℕ) - C.θ a < π) : Configuration (z + 1) where
  point := fun i => HMPT.projectFrom 0 (C.winPt a z i)
  xOrder := by
    intro i j hij
    have hi : i.val ≤ z := Nat.lt_succ_iff.1 i.isLt
    have hj : j.val ≤ z := Nat.lt_succ_iff.1 j.isLt
    have hij' : i.val < j.val := hij
    simp only [HMPT.projectFrom, Matrix.cons_val_zero, Pi.zero_apply, sub_zero]
    rw [C.winPt_tan hz hi, C.winPt_tan hz hj]
    apply strictMonoOn_tan
    · constructor
      · have : C.θ a ≤ C.θ (a + i.val : ℕ) := C.mono.monotone (by push_cast; omega)
        linarith
      · have : C.θ (a + i.val : ℕ) ≤ C.θ (a + z : ℕ) := C.mono.monotone (by push_cast; omega)
        linarith
    · constructor
      · have : C.θ a ≤ C.θ (a + j.val : ℕ) := C.mono.monotone (by push_cast; omega)
        linarith
      · have : C.θ (a + j.val : ℕ) ≤ C.θ (a + z : ℕ) := C.mono.monotone (by push_cast; omega)
        linarith
    · have : C.θ (a + i.val : ℕ) < C.θ (a + j.val : ℕ) := C.mono (by push_cast; omega)
      linarith
  generalPosition := by
    intro i j l hij hjl
    have hl : l.val ≤ z := Nat.lt_succ_iff.1 l.isLt
    have hij' : i.val < j.val := hij
    have hjl' : j.val < l.val := hjl
    rw [HMPT.orient_projectFrom_ne_zero_iff 0 _ _ _ (C.winPt_fst_pos hz (by omega)) (C.winPt_fst_pos hz (by omega))
      (C.winPt_fst_pos hz hl), C.orient_winPt]
    exact C.orient_win_ne hzn hij' hjl' hl

theorem winCfg_tri {a z : ℕ} (hzn : z < n) (hz : C.θ (a + z : ℕ) - C.θ a < π) {i j l : ℕ} (hij : i < j) (hjl : j < l)
    (hl : l ≤ z) : tri (C.winCfg hzn hz) i j l ↔
      orient (C.P (a + i : ℕ)) (C.P (a + j : ℕ)) (C.P (a + l : ℕ)) < 0 := by
  rw [tri_iff _ (by omega) (by omega) (by omega), ListGeometry.pointAt_eq _ i (by omega),
    ListGeometry.pointAt_eq _ j (by omega), ListGeometry.pointAt_eq _ l (by omega)]
  change 0 < orient (HMPT.projectFrom 0 (C.winPt a z i)) (HMPT.projectFrom 0 (C.winPt a z j))
    (HMPT.projectFrom 0 (C.winPt a z l)) ↔ _
  rw [HMPT.orient_projectFrom_pos_iff 0 _ _ _ (C.winPt_fst_pos hz (by omega)) (C.winPt_fst_pos hz (by omega))
    (C.winPt_fst_pos hz hl), C.orient_winPt]

/-- **Window polygon**: a far chain `l₁` (left turns) and a near chain `l₂` (right turns) from the offset `0` to the
offset `z` of a window of less than a half-turn form a convex polygon. -/
theorem window_polygon {a z : ℕ} (hzn : z < n) (hz : C.θ (a + z : ℕ) - C.θ a < π) {l₁ l₂ : List ℕ}
    (hgon : (cfg (C.winCfg hzn hz)).Gon l₁ l₂) (h1 : ∀ x ∈ l₁, x ≤ z) (h2 : ∀ x ∈ l₂, x ≤ z) {k : ℕ} (hk : 4 ≤ k)
    (hlen : l₁.length + l₂.length = k + 2) {S : Finset Point} (hS : ∀ i ≤ z, C.P (a + i : ℕ) ∈ S) :
    HasConvexNGon k S := by
  classical
  have hp := polygon_of_gon (C.winCfg hzn hz) (k := k) ⟨l₁, l₂, ⟨hgon, hlen⟩,
    fun x hx => Finset.mem_range.2 (Nat.lt_succ_iff.2 (h1 x hx)), fun x hx => Finset.mem_range.2 (Nat.lt_succ_iff.2 (h2 x hx))⟩
  -- back from the projection
  have himg : Finset.univ.image (C.winCfg hzn hz).point =
      (Finset.univ.image (fun i : Fin (z + 1) => C.winPt a z i)).image (HMPT.projectFrom 0) := by
    rw [Finset.image_image]; rfl
  rw [himg] at hp
  have hgp : GeneralPosition (Finset.univ.image (fun i : Fin (z + 1) => C.winPt a z i)) := by
    rw [generalPosition_iff_orient_ne_zero]
    intro u hu v hv w hw huv huw hvw
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨l, -, rfl⟩ := Finset.mem_image.mp hw
    have hij : i.val ≠ j.val := fun he => huv (by simp only [he])
    have hil : i.val ≠ l.val := fun he => huw (by simp only [he])
    have hjl : j.val ≠ l.val := fun he => hvw (by simp only [he])
    have key : ∀ {i j l : ℕ}, i < j → j < l → l ≤ z →
        orient (C.winPt a z i) (C.winPt a z j) (C.winPt a z l) ≠ 0 := by
      intro i j l h1 h2 h3
      rw [C.orient_winPt]
      exact C.orient_win_ne hzn h1 h2 h3
    have hi := Nat.lt_succ_iff.1 i.isLt
    have hj := Nat.lt_succ_iff.1 j.isLt
    have hl := Nat.lt_succ_iff.1 l.isLt
    have s1 : ∀ u v w : Point, orient u v w = -orient u w v := fun u v w => by unfold orient; ring
    have s2 : ∀ u v w : Point, orient u v w = -orient v u w := fun u v w => by unfold orient; ring
    have s3 : ∀ u v w : Point, orient u v w = -orient w v u := fun u v w => by unfold orient; ring
    have c1 : ∀ u v w : Point, orient u v w = orient w u v := fun u v w => by unfold orient; ring
    have c2 : ∀ u v w : Point, orient u v w = orient v w u := fun u v w => by unfold orient; ring
    rcases lt_or_gt_of_ne hij with hij | hij <;> rcases lt_or_gt_of_ne hil with hil | hil <;>
      rcases lt_or_gt_of_ne hjl with hjl | hjl
    · exact key hij hjl hl
    · rw [s1]; exact neg_ne_zero.2 (key hil hjl hj)
    · omega
    · rw [c1]; exact key hil hij hj
    · rw [s2]; exact neg_ne_zero.2 (key hij hil hl)
    · omega
    · rw [c2]; exact key hjl hil hi
    · rw [s3]; exact neg_ne_zero.2 (key hjl hij hi)
  have hw := HMPT.hasConvexNGon_of_projectFrom (S := Finset.univ.image (fun i : Fin (z + 1) => C.winPt a z i)) 0 hk hgp
    (by
      intro p hp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hp
      exact C.winPt_fst_pos hz (Nat.lt_succ_iff.1 i.isLt)) hp
  -- back from the rotation
  set φ := (C.θ a + C.θ (a + z : ℕ)) / 2 with hφ
  have hd : (![sin φ, cos φ] : Point) 0 ^ 2 + (![sin φ, cos φ] : Point) 1 ^ 2 ≠ 0 := by
    have : sin φ ^ 2 + cos φ ^ 2 = 1 := sin_sq_add_cos_sq φ
    simp [this]
  have hrot := hw.linearEquiv (tiltE ![sin φ, cos φ] hd 0)
  refine hrot.mono ?_
  intro p hp
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hq
  have : tiltE ![sin φ, cos φ] hd 0 (C.winPt a z i) = C.P (a + i.val : ℕ) := by
    ext j
    fin_cases j
    · change tiltE ![sin φ, cos φ] hd 0 (C.winPt a z i) 0 = C.P (a + i.val : ℕ) 0
      rw [tiltE_fst]
      simp only [winPt, P, pol_fst, pol_snd, ← hφ, Matrix.cons_val_zero, Matrix.cons_val_one, zero_mul, add_zero]
      have : cos (C.θ (a + i.val : ℕ)) = cos (C.θ (a + i.val : ℕ) - φ + φ) := by rw [sub_add_cancel]
      rw [this, cos_add]; ring
    · change tiltE ![sin φ, cos φ] hd 0 (C.winPt a z i) 1 = C.P (a + i.val : ℕ) 1
      rw [tiltE_snd]
      simp only [winPt, P, pol_fst, pol_snd, ← hφ, Matrix.cons_val_zero, Matrix.cons_val_one]
      have : sin (C.θ (a + i.val : ℕ)) = sin (C.θ (a + i.val : ℕ) - φ + φ) := by rw [sub_add_cancel]
      rw [this, sin_add]; ring
  rw [this]
  exact hS i (Nat.lt_succ_iff.1 i.isLt)

end Conf
end Ang.Geo
