import L13.NumericBridge
import Lean.Util.CollectAxioms

open Lean

run_cmd
  let env ← getEnv
  let (_, visited) := ((CollectAxioms.collect ``L13.short_number_of_budget69).run env).run {}
  let allowed := [`propext, `Classical.choice, `Quot.sound]
  unless visited.axioms.toList.all allowed.contains && allowed.all visited.axioms.contains do
    throwError "unexpected axiom list {visited.axioms}"
  for n in [``N66R15.n66_bound_54, ``L13.ShortResidual.residual_of_n857, ``L13.n857_of_verdicts] do
    unless visited.visited.contains n do throwError "missing proof {n}"
  for n in [`Res116.root, `Res117.root, `Res117.Base2650Valid, `OmissionResidual32Bridge2650.all_rows_2650] do
    if visited.visited.contains n then throwError "unexpected residual dependency {n}"
  logInfo m!"Short numeric bridge visited {visited.visited.size} constants and depends on {visited.axioms}."

/-- info: 'L13.number_of_budget69' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms L13.number_of_budget69
