import B5Text.Normal
import Tree.Model

/-!
# The five rows: `B5Cap` from verdicts on formula texts

`FiveVerdict` is about the 256 formulas `cube5 P` (the files `c5_*`), `SquareVerdict` about the 16 formulas `cube4 P`
(the files `sq302_*`). `CNF.dimacs` of the core library writes a formula as text; the SHA-256 of these
texts are in `evidence/verdicts248.tsv`. Both verdicts are hypotheses here; the evidence for them is outside the kernel.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase

namespace B5Text

/-- **Verdict for the five rows**: the 256 formulas `cube5 P` are unsatisfiable. -/
def FiveVerdict : Prop := ∀ P ∈ patterns cores5, (cube5 P).Unsat

theorem noModel_five (V : FiveVerdict) : B5M.NoModel B5M.R5 B5M.K5 24 := by
  refine fun n hn => ⟨fun M => ?_⟩
  obtain ⟨M'⟩ := mod_of_model (h := 0) (names_eq R5) (M : B5M.Model R5 K5 n) (absurd rfl)
  exact (Refuted.no_model (O := { nf := true }) V (by decide) hn).false M'

/-- the 272 verdicts: 16 + 256 formulas -/
structure B5Verdicts : Prop where
  square : SquareVerdict
  five : FiveVerdict

theorem b5Cap_of_verdicts (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) (V : B5Verdicts) : B5Cap :=
  B5M.b5Cap_of_noModel h2 h3 (noModel_square V.square) (noModel_five V.five)

end B5Text

#print axioms B5Text.b5Cap_of_verdicts
