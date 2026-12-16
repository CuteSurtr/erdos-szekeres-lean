import E3.Main

/-!
# Axiom audit for `E3LEAN20261216`

Confirms every headline theorem depends only on standard axioms (`[propext, Quot.sound]` for the
pure printer/parser/semantics bridge, `[propext, Classical.choice, Quot.sound]` when composed
with `Std.Tactic.BVDecide.LRAT.check_sound`).
-/

/-- info: 'E3.dimacs_eq_spec' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms E3.dimacs_eq_spec

/-- info: 'E3.dimacs_eq_headerR_append_body' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms E3.dimacs_eq_headerR_append_body

/-- info: 'E3.dimacs_eq_render' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms E3.dimacs_eq_render

/-- info: 'E3.not_dimacsSatisfiable_cnfToEncB_of_unsat' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms E3.not_dimacsSatisfiable_cnfToEncB_of_unsat

/-- info: 'E3.parseDimacs_headerR_dimacsBody_some' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms E3.parseDimacs_headerR_dimacsBody_some

/-- info: 'E3.parseDimacs_dimacs_eq' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms E3.parseDimacs_dimacs_eq

/-- info: 'E3.textUnsat_of_lrat_strict' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.textUnsat_of_lrat_strict

/-- info: 'E3.textUnsat_of_lrat_tolerant' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.textUnsat_of_lrat_tolerant

/-- info: 'E3.textUnsat_of_lrat_split' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.textUnsat_of_lrat_split

/-- info: 'E3.textUnsat_of_leanlrat2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.textUnsat_of_leanlrat2

/-- info: 'E3.unsat_of_lrat_strict_render' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.unsat_of_lrat_strict_render

/-- info: 'E3.unsat_of_leanlrat2_render' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.unsat_of_leanlrat2_render

/-- info: 'E3.n857_fullUnsat_of_lrat_strict' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.n857_fullUnsat_of_lrat_strict

/-- info: 'E3.n857_fullUnsat_of_leanlrat2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.n857_fullUnsat_of_leanlrat2

/-- info: 'E3.n857_subUnsat_of_lrat_strict' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.n857_subUnsat_of_lrat_strict

/-- info: 'E3.n857_subUnsat_of_leanlrat2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms E3.n857_subUnsat_of_leanlrat2
