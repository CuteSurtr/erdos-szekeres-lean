import ThmA.Main
import Geo4.Main4
import LeanLB.Main
import LeanLB.Main7

/-!
# RESULTS row C7: the largest symmetric sets without a convex heptagon

Upper bounds from the verdicts of rows C2 to C5 and from Baek's theorem (mirror); lower bounds: the sets of `LEANLB7_20261126` (kernel evaluation).
-/

namespace RowC7

open ErdosSzekeres ErdosSzekeres.SymReduction

/-- The sizes of the sets in general position without a convex heptagon that are invariant under the rotation by `θ` about some point. -/
def rotSizes (θ : ℝ) : Set ℕ := {m | ∃ (c : Point) (S : Finset Point), GeneralPosition S ∧ LeanLB.Invariant (LeanLB.rotAbout c θ) S ∧ ¬HasConvexNGon 7 S ∧ S.card = m}

/-- The same for the reflections in lines. -/
def mirSizes : Set ℕ := {m | ∃ (n0 n1 c : ℝ) (S : Finset Point), n0 ^ 2 + n1 ^ 2 = 1 ∧ GeneralPosition S ∧ (∀ p ∈ S, LeanLB.lineRefl n0 n1 c p ∈ S) ∧
  ¬HasConvexNGon 7 S ∧ S.card = m}

theorem rot_eq (c : Point) (θ : ℝ) : LeanLB.rotAbout c θ = rotAbout c θ := rfl

/-- Invariance under a rotation, with complex numbers. -/
theorem inv_crot {S : Finset Point} {c : Point} {θ : ℝ} (h : LeanLB.Invariant (LeanLB.rotAbout c θ) S) :
    Invariant (crot (toC c) (Complex.exp (θ * Complex.I))) S := by
  rw [← rotAbout_eq_crot]
  exact h

/-- **Threefold:** at most 31 points. -/
theorem upper3 (h3 : Threefold33) {S : Finset Point} {c : Point} (hgp : GeneralPosition S) (hinv : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / 3)) S)
    (hno : ¬HasConvexNGon 7 S) : S.card ≤ 31 := by
  by_contra hgt
  apply hno
  have hprim := isPrimitiveRoot_rot3
  have hi := inv_crot hinv
  have hlow : S.card - 1 ≤ (S.erase (ofC (toC c))).card := Finset.pred_card_le_card_erase
  obtain ⟨hdvd, hsel⟩ := rot_erase_facts Nat.prime_three hprim.pow_eq_one (hprim.ne_one (by norm_num)) hi
  obtain ⟨T, hTS, hcT, hTinv, hTcard⟩ := hsel 11 (by omega)
  rw [ofC_toC] at hcT
  refine (h3 T c (hgp.mono hTS) (by omega) hcT ?_).mono hTS
  rw [rotAbout_eq_crot]
  exact hTinv

/-- **Fivefold:** at most 31 points. -/
theorem upper5 (h5 : Fivefold35) {S : Finset Point} {c : Point} (hgp : GeneralPosition S) (hinv : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / 5)) S)
    (hno : ¬HasConvexNGon 7 S) : S.card ≤ 31 := by
  by_contra hgt
  apply hno
  have hprim := isPrimitiveRoot_rot5
  have hi := inv_crot hinv
  have hlow : S.card - 1 ≤ (S.erase (ofC (toC c))).card := Finset.pred_card_le_card_erase
  obtain ⟨hdvd, hsel⟩ := rot_erase_facts Nat.prime_five hprim.pow_eq_one (hprim.ne_one (by norm_num)) hi
  obtain ⟨T, hTS, hcT, hTinv, hTcard⟩ := hsel 7 (by omega)
  rw [ofC_toC] at hcT
  refine (h5 T c (hgp.mono hTS) (by omega) hcT ?_).mono hTS
  rw [rotAbout_eq_crot]
  exact hTinv

theorem half_of_rot {S : Finset Point} {c : Point} (hinv : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / 2)) S) : Invariant (halfTurn c) S := by
  have h := inv_crot hinv
  rw [halfTurn_eq_crot]
  have e : Complex.exp (((2 * Real.pi / 2 : ℝ) : ℂ) * Complex.I) = -1 := by
    rw [show (2 * Real.pi / 2 : ℝ) = Real.pi by ring, Complex.exp_pi_mul_I]
  rwa [e] at h

/-- **Half-turn:** at most 32 points. -/
theorem upper2 (h2 : HalfTurn34) {S : Finset Point} {c : Point} (hgp : GeneralPosition S) (hinv : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / 2)) S)
    (hno : ¬HasConvexNGon 7 S) : S.card ≤ 32 := by
  by_contra hgt
  exact hno (case_halfTurn h2 hgp (by omega) (half_of_rot hinv))

theorem iterate_rot (c : Point) (θ : ℝ) (k : ℕ) : (LeanLB.rotAbout c θ)^[k] = LeanLB.rotAbout c (k * θ) := by
  rw [rot_eq, rot_eq, rotAbout_eq_crot, rotAbout_eq_crot, crot_iterate, ← Complex.exp_nat_mul]
  congr 2
  push_cast
  ring

/-- **Sixfold:** at most 30 points. -/
theorem upper6 (h3 : Threefold33) {S : Finset Point} {c : Point} (hgp : GeneralPosition S) (hinv : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / 6)) S)
    (hno : ¬HasConvexNGon 7 S) : S.card ≤ 30 := by
  have hit : ∀ k, LeanLB.Invariant ((LeanLB.rotAbout c (2 * Real.pi / 6))^[k]) S := fun k => Invariant.iterate (f := LeanLB.rotAbout c (2 * Real.pi / 6)) hinv k
  have i3 : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / 3)) S := by
    have h := hit 2
    rw [iterate_rot] at h
    convert h using 2
    push_cast
    ring
  have i2 : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / 2)) S := by
    have h := hit 3
    rw [iterate_rot] at h
    convert h using 2
    push_cast
    ring
  have h31 := upper3 h3 hgp i3 hno
  by_contra hgt
  obtain ⟨hcS, hdvd2, -⟩ := halfTurn_facts hgp (by omega) (half_of_rot i2)
  have hprim := isPrimitiveRoot_rot3
  obtain ⟨hdvd3, -⟩ := rot_erase_facts Nat.prime_three hprim.pow_eq_one (hprim.ne_one (by norm_num)) (inv_crot i3)
  rw [ofC_toC, Finset.erase_eq_of_notMem hcS] at hdvd3
  omega

/-- **Order at least 7:** only the centre. -/
theorem upper_big {n : ℕ} (hn : 7 ≤ n) {S : Finset Point} {c : Point} (hinv : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / n)) S) (hno : ¬HasConvexNGon 7 S) :
    S ⊆ {c} := by
  classical
  intro q hq
  rw [Finset.mem_singleton]
  by_contra hqc
  apply hno
  set w := Complex.exp (((2 * Real.pi / n : ℝ) : ℂ) * Complex.I) with hw
  have hprim : IsPrimitiveRoot w n := by
    have h := Complex.isPrimitiveRoot_exp n (by omega)
    rw [hw]
    convert h using 2
    push_cast
    ring
  have hi : Invariant (crot (toC c) w) S := inv_crot hinv
  have hwn : w ^ n = 1 := hprim.pow_eq_one
  have hnw : Complex.normSq w = 1 := by
    have h1 : Complex.normSq w ^ n = 1 := by rw [← map_pow, hwn, map_one]
    exact (pow_eq_one_iff_of_nonneg (Complex.normSq_nonneg w) (by omega)).1 h1
  have hmin : Function.minimalPeriod (crot (toC c) w) q = n := by
    have hper : Function.IsPeriodicPt (crot (toC c) w) n q := by
      change (crot (toC c) w)^[n] q = q
      rw [crot_iterate, hwn, crot_one]
      rfl
    refine Nat.dvd_antisymm hper.minimalPeriod_dvd (hprim.dvd_of_pow_eq_one _ ?_)
    by_contra hne
    have h2 : (crot (toC c) w)^[Function.minimalPeriod (crot (toC c) w) q] q = q := Function.iterate_minimalPeriod
    rw [crot_iterate, crot_eq_self_iff hne] at h2
    exact hqc (toC_injective h2)
  have hOS : orbitFS (crot (toC c) w) n q ⊆ S := orbitFS_subset hi hq
  have hOcard : (orbitFS (crot (toC c) w) n q).card = n := card_orbitFS_of_minimalPeriod hmin
  have hconc : ∀ x ∈ orbitFS (crot (toC c) w) n q, eDist2 x (ofC (toC c)) = eDist2 q (ofC (toC c)) := by
    intro x hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hx
    rw [crot_iterate]
    exact eDist2_crot_center (by rw [map_pow, hnw, one_pow]) q
  exact hasConvexNGon_of_concyclic hOS (ofC (toC c)) _ hconc (by omega)

/-- **RESULTS row C7.** The largest sets in general position without a convex heptagon have 31 points (threefold), 28 (fourfold), 31 (fivefold), 30 (sixfold), 32 (half-turn) and 32
(mirror); a rotation of order at least 7 allows only the centre. The hypotheses are the CERTIFIED verdicts of THMA20261201 and of the fourfold text. -/
theorem rowC7 {d : ℕ} (V : ThmA.Verdicts d)
    (h4 : ∀ (nv : ℕ) (G : List (List ℤ)), EncB.parseDimacs EncB.Cut4.cutText = some (nv, G) → ¬EncB.DimacsSatisfiable G) :
    IsGreatest (rotSizes (2 * Real.pi / 3)) 31 ∧ IsGreatest (rotSizes (2 * Real.pi / 4)) 28 ∧ IsGreatest (rotSizes (2 * Real.pi / 5)) 31 ∧
    IsGreatest (rotSizes (2 * Real.pi / 6)) 30 ∧ IsGreatest (rotSizes (2 * Real.pi / 2)) 32 ∧ IsGreatest mirSizes 32 ∧
    ∀ n : ℕ, 7 ≤ n → ∀ (c : Point) (S : Finset Point), LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / n)) S → ¬HasConvexNGon 7 S → S ⊆ {c} := by
  have h3 := ThmA.threefold33 V
  refine ⟨⟨⟨0, _, LeanLB.threefold31.2.1, LeanLB.threefold31.2.2.1, LeanLB.threefold31.2.2.2, LeanLB.threefold31.1⟩, ?_⟩,
    ⟨⟨0, _, LeanLB.fourfold28.2.1, LeanLB.fourfold28.2.2.1, LeanLB.fourfold28.2.2.2, LeanLB.fourfold28.1⟩, ?_⟩,
    ⟨⟨0, _, LeanLB.fivefold31.2.1, LeanLB.fivefold31.2.2.1, LeanLB.fivefold31.2.2.2, LeanLB.fivefold31.1⟩, ?_⟩,
    ⟨⟨0, _, LeanLB.sixfold30.2.1, LeanLB.sixfold30.2.2.1, LeanLB.sixfold30.2.2.2, LeanLB.sixfold30.1⟩, ?_⟩,
    ⟨⟨0, _, LeanLB.halfturn32.2.1, LeanLB.halfturn32.2.2.1, LeanLB.halfturn32.2.2.2, LeanLB.halfturn32.1⟩, ?_⟩,
    ⟨⟨1, 0, 0, _, by norm_num, LeanLB.mirror32.2.1, LeanLB.mirror32.2.2.1, LeanLB.mirror32.2.2.2, LeanLB.mirror32.1⟩, ?_⟩,
    fun n hn c S hinv hno => upper_big hn hinv hno⟩
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper3 h3 hgp hinv hno
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    by_contra hgt
    exact hno (EncB.Cut4.fourfold_heptagon_of_text h4 S c hgp hinv (by omega))
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper5 (ThmA.fivefold35 V) hgp hinv hno
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper6 h3 hgp hinv hno
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper2 (ThmA.halfTurn34 V) hgp hinv hno
  · rintro m ⟨n0, n1, c, S, hn, hgp, hinv, hno, rfl⟩
    exact MirrorOdd.mirror_seven_line hn S hgp hinv hno

end RowC7
