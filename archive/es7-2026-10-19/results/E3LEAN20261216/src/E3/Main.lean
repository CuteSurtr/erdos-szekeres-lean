import E3.Bridge
import E3.LeanLrat2Bridge
import E3.N857Bridge

/-!
# Headline entry point for `E3LEAN20261216`

Collects all Lean-checked E3 parser/semantics bridge theorems between `EncB` (`EncB.parseDimacs`,
`EncB.render`, `EncB.DimacsSatisfiable`) and Lean core's verified LRAT checker
(`Std.Sat.CNF.dimacs`, `Std.Sat.CNF.Unsat`, `Std.Tactic.BVDecide.LRAT.check_sound`):
- `E3.dimacs_eq_spec`, `E3.dimacs_eq_headerR_append_body`, `E3.dimacs_eq_render`
- `E3.not_dimacsSatisfiable_cnfToEncB_of_unsat`
- `E3.parseDimacs_headerR_dimacsBody_some`, `E3.parseDimacs_dimacs_eq`
- `E3.textUnsat_of_lrat_strict`, `E3.textUnsat_of_lrat_tolerant`, `E3.textUnsat_of_lrat_split`
- `E3.textUnsat_of_leanlrat2`
- `E3.unsat_of_lrat_strict_render`, `E3.unsat_of_lrat_tolerant_render`, `E3.unsat_of_leanlrat2_render`
- `E3.n857_fullUnsat_of_lrat_strict`, `E3.n857_fullUnsat_of_leanlrat2`,
  `E3.n857_subUnsat_of_lrat_strict`, `E3.n857_subUnsat_of_leanlrat2`
-/
