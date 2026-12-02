import Five.ThmA
open ErdosSzekeres ErdosSzekeres.SymReduction
-- the rotation by 2π/5 in coordinates
example (S : Finset Point) (c : Point) (hgp : GeneralPosition S) (hcard : 32 ≤ S.card) (hinv : Invariant (rotAbout c (2 * Real.pi / 5)) S) : HasConvexNGon 7 S := by
  rw [rotAbout_eq_crot] at hinv
  exact Five.rowC4 hgp hcard isPrimitiveRoot_rot5 hinv
-- the old hypothesis "the text is unsatisfiable" is not used any more: the clause list itself has no model
example (τ : ℕ → Prop) (h1 : τ 1) (h : ∀ cl ∈ Tri.fiveAll, ∃ x ∈ cl, EncB.CodeLitHolds τ x) : False := Tri.Geo.no_model τ h1 h
-- the clause of a descriptor, and the membership
example : Five.cl 13 0 1 0 0 0 0 ∈ Tri.fiveAll := Five.mem_fiveAll (by decide +kernel)
