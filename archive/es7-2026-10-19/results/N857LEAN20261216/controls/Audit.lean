import N857Geo.Main

/-!
# Axiom audit for `N857LEAN20261216`

Confirms that all headline theorems depend ONLY on the three standard axioms
`[propext, Classical.choice, Quot.sound]` (zero `sorry`, zero `native_decide`, zero custom axioms).
-/

/-- info: 'N857Enc.leaves96_length' does not depend on any axioms -/
#guard_msgs in
#print axioms N857Enc.leaves96_length

/-- info: 'N857Enc.rows2364_length' does not depend on any axioms -/
#guard_msgs in
#print axioms N857Enc.rows2364_length

/-- info: 'N857Enc.rows2364_nodup' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms N857Enc.rows2364_nodup

/-- info: 'N857Enc.covers_leaves96' depends on axioms: [propext] -/
#guard_msgs in
#print axioms N857Enc.covers_leaves96

/-- info: 'N857Enc.fullUnsat_of_text_take' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms N857Enc.fullUnsat_of_text_take

/-- info: 'N857Enc.fullUnsat_of_text' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms N857Enc.fullUnsat_of_text

/-- info: 'N857Enc.subUnsat_of_text' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms N857Enc.subUnsat_of_text

/-- info: 'N857Enc.base_unsat_of_cubes' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms N857Enc.base_unsat_of_cubes

/-- info: 'N857Geo.capCup46_holds' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms N857Geo.capCup46_holds

/-- info: 'N857Geo.sub_row_valid' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms N857Geo.sub_row_valid

/-- info: 'N857Geo.n857_bound_of_verdicts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms N857Geo.n857_bound_of_verdicts

/-- info: 'N857Geo.n857_bound_43' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms N857Geo.n857_bound_43

/-- info: 'N857Geo.forces_301_of_verdicts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms N857Geo.forces_301_of_verdicts

/-- info: 'N857Geo.avoiding_300_of_verdicts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms N857Geo.avoiding_300_of_verdicts
