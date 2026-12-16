import Four.RowC5
open ErdosSzekeres ErdosSzekeres.SymReduction

-- Rotation by 2π/4 = π/2 in coordinates, at least 29 points, no SAT verdict
example (S : Finset Point) (c : Point) (hgp : GeneralPosition S) (hcard : 29 ≤ S.card)
    (hinv : Invariant (rotAbout c (2 * Real.pi / 4)) S) : HasConvexNGon 7 S := by
  rw [rotAbout_eq_crot] at hinv
  exact Four.rowC5 hgp hcard Four.isPrimitiveRoot_rot4 hinv

-- No model of EncB 4 7 8 + valid cuts exists, without any SAT verdict hypothesis
example (M : EncB.Model 4 7 8)
    (hcut : ∀ C : EncB.Cut4.Cut, C.ok = true → ∃ x ∈ C.clause, EncB.CodeLitHolds M.τc x) : False :=
  Four.no_model M hcut

-- Last step is the empty clause and passes stOk
example : Four.lcAt 40776 = 0 := by decide +kernel
example : Four.stOk 40776 = true := by decide +kernel
