import ES248.Dimacs
import Wide.Final248V

/-!
# The final theorem; none of its new verdicts is true for free

`TextUnsat t` holds for a text that the parser refuses. For every new text the parser gives exactly the intended clauses, so `TextUnsat`
is the unsatisfiability of these clauses. In the last theorem B5 is given by its 272 texts and the label
formulas by their four texts. Only the N66 hypotheses `c`, `r` still speak about formulas; their step from the texts is in Lean already
(`N66R15.cubesUnsat105R_of_texts`, `N66R15.rowCertsUnsat_of_texts`, N66R15Geo/Final.lean) and is not used here.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 N857Enc EncB

namespace ES248

theorem textUnsat_of_parse {t : String} {nv : ℕ} {F : List (List ℤ)} (h : parseDimacs t = some (nv, F)) :
    TextUnsat t ↔ ¬ DimacsSatisfiable F := by
  constructor
  · intro u; exact u _ _ h
  · intro u nv' F' e
    rw [h] at e
    obtain ⟨-, rfl⟩ := Prod.mk.inj (Option.some.inj e)
    exact u

theorem lockText_iff : TextUnsat LockPts.lockText ↔ ¬ DimacsSatisfiable LockPts.clauses := textUnsat_of_parse LockPts.parse_text
theorem ll_iff : TextUnsat SixPts.ll.text ↔ ¬ DimacsSatisfiable SixPts.ll.clauses := textUnsat_of_parse (SixPts.parse_text _)
theorem ml_iff : TextUnsat SixPts.ml.text ↔ ¬ DimacsSatisfiable SixPts.ml.clauses := textUnsat_of_parse (SixPts.parse_text _)
theorem l4m2_iff : TextUnsat Five.l4m2 ↔ ¬ DimacsSatisfiable (Five.clauses 4 (Five.parseRows Five.l4m2Data)) :=
  textUnsat_of_parse (Five.parse_text _ _)
theorem l3m3_iff : TextUnsat Five.l3m3 ↔ ¬ DimacsSatisfiable (Five.clauses 3 (Five.parseRows Five.l3m3Data)) :=
  textUnsat_of_parse (Five.parse_text _ _)

/-- **ES(8) ≤ 248**, with verdicts on texts in place of `B5Verdicts` (272 texts) and `LabelVerdicts` (four texts). -/
theorem forces_248_of_texts (k2 : TextUnsat (OneLetter.Enc.cnf 2 13).dimacs) (k3 : TextUnsat (OneLetter.Enc.cnf 3 17).dimacs)
    (k4 : TextUnsat (OneLetter.Enc.cnf 4 20).dimacs) (k5 : TextUnsat (OneLetter.Enc.cnf 5 22).dimacs) {accept} (sound : ∀ t, accept t → TextUnsat t)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat) (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept)
    (h4 : ∀ P ∈ B5Text.patterns B5Text.cores4, TextUnsat (B5Text.cube4 P).dimacs)
    (h5 : ∀ P ∈ B5Text.patterns B5Text.cores5, TextUnsat (B5Text.cube5 P).dimacs)
    (l5 : TextUnsat LockPts.lockText) (ll : TextUnsat SixPts.ll.text) (ml : TextUnsat SixPts.ml.text)
    (l4m2 : TextUnsat Five.l4m2) (l3m3 : TextUnsat Five.l3m3) : ForcesConvexNGon 248 8 :=
  TwoCase.Wide.forces_248_of_verdicts (labelVerdicts_of_texts k2 k3 k4 k5) sound c r hc hr (b5Verdicts_of_texts h4 h5) l5 ll ml l4m2 l3m3

end ES248

#print axioms ES248.lockText_iff
#print axioms ES248.l4m2_iff
#print axioms ES248.l3m3_iff
#print axioms ES248.forces_248_of_texts
#print N857Enc.TextUnsat
#print TwoCase.Typed.LockSum
#print ErdosSzekeres.ForcesConvexNGon
