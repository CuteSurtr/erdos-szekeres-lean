import L13.ShortResidual
import Lean.Util.CollectAxioms

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows L13.ShortResidual

example {C : Nat} : N857Bound C → Partition.ResidualBound (9*C/4+22) := residual_of_n857
example : N857Bound 42 → Partition.ResidualBound 116 := residual_116
example : N857Bound 41 → Partition.ResidualBound 114 := residual_114
example : Partition.BalancedBound 182 → N857Bound 42 → ForcesConvexNGon 300 8 := forces_300

/-- info: 'L13.ShortResidual.residual_of_n857' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms residual_of_n857

open Lean in
run_cmd
  let env ← getEnv
  let (_, visited) := ((CollectAxioms.collect ``residual_of_n857).run env).run {}
  let required := [``BaekGeometry.geometric_capacity22, ``L13.Ferrers.growth, ``ResidualRanks.labels_increasing]
  for n in required do
    unless visited.visited.contains n do throwError "missing geometric dependency {n}"
  for n in [`Res116.root, `Res117.root, `Res117.Base2650Valid, `ES301Rows.N66Bound,
      `OmissionResidual32Bridge2650.all_rows_2650] do
    if visited.visited.contains n then throwError "unexpected legacy dependency {n}"
  logInfo m!"Checked {visited.visited.size} transitive constants and the geometric dependency guards."
