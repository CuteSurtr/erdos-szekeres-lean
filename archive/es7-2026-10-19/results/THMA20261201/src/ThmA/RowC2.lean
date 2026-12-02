-- written by the reviewer of 30 Nov 2026 (an AI model, not a person); kept as received except for this line
import GeoTri.SymLink
/-! Reviewer's file: the RESULTS wording of row C2 ("33 points invariant under a rotation of order 3") from the threefold texts only. -/
open ErdosSzekeres ErdosSzekeres.SymReduction Function

/-- Any rotation of order 3 (angle 2π/3 or 4π/3: `w` a primitive cube root of 1), any centre, at least 32 points, no hypothesis `c ∉ S`. -/
theorem rowC2 {d : ℕ} (h : Tri.TextsOk d) {S : Finset Point} {c w : ℂ} (hgp : GeneralPosition S) (hcard : 32 ≤ S.card)
    (hprim : IsPrimitiveRoot w 3) (hinvw : Invariant (crot c w) S) : HasConvexNGon 7 S := by
  have h3 : Threefold33 := Tri.Geo.symThreefold33_of_texts h
  have hw : w ^ 3 = 1 := hprim.pow_eq_one
  have hw1 : w ≠ 1 := hprim.ne_one (by norm_num)
  have hlow : S.card - 1 ≤ (S.erase (ofC c)).card := Finset.pred_card_le_card_erase
  obtain ⟨hdvd, hsel⟩ := rot_erase_facts Nat.prime_three hw hw1 hinvw
  obtain ⟨T, hTS, hcT, hTinv, hTcard⟩ := hsel 11 (by omega)
  obtain ⟨e, -, he⟩ := hprim.eq_pow_of_pow_eq_one isPrimitiveRoot_rot3.pow_eq_one
  have hTinv' : Invariant (rotAbout (ofC c) (2 * Real.pi / 3)) T := by
    rw [rotAbout_eq_crot, toC_ofC, ← he, ← crot_iterate]
    exact hTinv.iterate e
  exact (h3 T (ofC c) (hgp.mono hTS) (by omega) hcT hTinv').mono hTS

/-- The same for an arbitrary Euclidean isometry of order 3 (`g^[3] = id`, `g ≠ id`). -/
theorem rowC2_iso {d : ℕ} (h : Tri.TextsOk d) {S : Finset Point} {g : Point → Point} (hgp : GeneralPosition S)
    (hcard : 32 ≤ S.card) (hg : IsEucIsometry g) (hne : g ≠ id) (h3 : g^[3] = id) (hinv : Invariant g S) :
    HasConvexNGon 7 S := by
  rcases isometry_structure (by omega) hg hne hinv with ⟨c, a, hgrot, ha1, -⟩ | ⟨A, u, hu1, hgrefl⟩
  · have ha3 : a ^ 3 = 1 := by
      have h' := congrFun h3 (ofC (c + 1))
      rw [hgrot, crot_iterate] at h'
      have h'' := congrArg toC h'
      rw [toC_crot] at h''
      simp only [toC_ofC, id] at h''
      linear_combination h''
    have hprim : IsPrimitiveRoot a 3 := by
      refine IsPrimitiveRoot.mk_of_lt a (by norm_num) ha3 ?_
      intro l hl0 hl3 hal
      interval_cases l
      · exact ha1 (by simpa using hal)
      · apply ha1
        have : a ^ 3 = a ^ 2 * a := by ring
        rw [this, hal, one_mul] at ha3
        exact ha3
    exact rowC2 h hgp hcard hprim (hgrot ▸ hinv)
  · exfalso
    apply hne
    have h2 : ∀ p, g (g p) = p := fun p => by rw [hgrefl]; exact reflLine_involutive hu1 p
    funext p
    have := congrFun h3 p
    simpa [Function.iterate_succ, h2] using this

#print axioms rowC2
#print axioms rowC2_iso
