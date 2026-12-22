import L13.Crossed
import Lean.Util.CollectAxioms

open ErdosSzekeres.Omission ES301Rows L13.WordOwners
open L13.WordOwners.Residual

example {C : Nat} : N857Bound C → Partition.ResidualBound ((12*C+77)/5) := crossed_residual
example : N857Bound 41 → Partition.ResidualBound 113 := residual_113
example : N857Bound 42 → Partition.ResidualBound 116 := residual_116
example : N857Bound 42 → N66Bound 53 → Partition.ResidualBound 115 := residual_115
example (g : Residual 116) : N857Bound 42 → g.dd = 54 ∧ g.dr = 40 ∧ g.rr = 22 := g.rigid_116

open Lean in
run_cmd
  let env ← getEnv
  for target in [``crossed_residual, ``residual_115, ``rigid_116] do
    let (_, st) := ((CollectAxioms.collect target).run env).run {}
    let allowed := [`propext, `Classical.choice, `Quot.sound]
    unless st.axioms.toList.all allowed.contains && allowed.all st.axioms.contains do
      throwError "unexpected axioms {st.axioms}"
    for n in [``L13.WordDeletion.delete_prescribed, ``BaekGeometry.geometric_capacity22,
        ``ResidualRanks.labels_increasing, ``crossed_count, ``first_count] do
      unless st.visited.contains n do throwError "missing geometric dependency {n}"
    for n in [`Res116.root, `Res117.root, `Res117.Base2650Valid, `OmissionResidual32Bridge2650.all_rows_2650] do
      if st.visited.contains n then throwError "unexpected archive dependency {n}"
    unless st.visited.contains ``N66Bound == (target == ``residual_115) do
      throwError "unexpected N66 dependency"
    logInfo m!"{target} visited {st.visited.size} constants and depends on {st.axioms}."
