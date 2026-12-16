import Res116.Main

/-!
# Axiom audit for `RES116LEAN20261216`

Confirms that every headline theorem depends only on `[propext, Classical.choice, Quot.sound]`.
-/

/-- info: 'Res116.root' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Res116.root

/-- info: 'Res116.excludes_2656_zero' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Res116.excludes_2656_zero

/-- info: 'Res116.residual_bound_116' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Res116.residual_bound_116

/-- info: 'Res116.forces_300' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Res116.forces_300

/-- info: 'Res116.avoiding_299' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Res116.avoiding_299

/-- info: 'Res116.forces_300_of_verdicts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Res116.forces_300_of_verdicts
