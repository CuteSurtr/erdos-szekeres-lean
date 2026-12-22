import Lean
import Lean.Util.FoldConsts

/-! Compare closed serialized theorem types against their checked geometric templates.
This reads only the named objects. It complements the kernel replay of their proofs. -/

open Lean

private unsafe def declarations (mod : Name) : IO (Std.HashMap Name ConstantInfo) := do
  let (d, _) ← readModuleData (← findOLean mod)
  return Std.HashMap.ofList (d.constNames.zip d.constants).toList

private def specialize (t : Expr) (accept : Name) : IO Expr := do
  let .forallE _ _ body _ := t | throw (IO.userError "missing verdict predicate parameter")
  let mut form := body.instantiate1 (mkConst accept)
  -- Neither the soundness argument nor the balanced arithmetic proof occurs in the final type.
  for _ in [0:2] do
    let .forallE _ _ body _ := form | throw (IO.userError "incomplete bridge type")
    let a := body.instantiate1 (.sort .zero)
    let b := body.instantiate1 (.sort (.succ .zero))
    unless a == b do throw (IO.userError "conclusion depends on a proof argument")
    form := a
  return form

unsafe def main (args : List String) : IO UInt32 := do
  let [which] := args | throw (IO.userError "expected Final or Number")
  initSearchPath (← findSysroot)
  let numeric := which == "Number"
  unless numeric || which == "Final" do throw (IO.userError "unknown module")
  let bridgeMod := if numeric then `L13.NumericBridge else `L13.Legacy
  let bridgeName := if numeric then `L13.number_of_budget69 else `L13.forces_of_budget69
  let some template := (← declarations bridgeMod).get? bridgeName | throw (IO.userError "missing bridge")
  let dest ← declarations ("L13." ++ which).toName
  let names := if numeric then [
      ("esNumber_eight_le_300_of_texts", `N857Enc.TextUnsat, `L13.number_of_budget69),
      ("esNumber_eight_le_300_of_leanLrat", `L13.LeanLratVerdict, `L13.number_of_budget69),
      ("esNumber_eight_le_300_short_of_texts", `N857Enc.TextUnsat, `L13.short_number_of_budget69),
      ("esNumber_eight_le_300_short_of_leanLrat", `L13.LeanLratVerdict, `L13.short_number_of_budget69)]
    else [
      ("forces_300_of_texts", `N857Enc.TextUnsat, `L13.forces_of_budget69),
      ("forces_300_of_leanLrat", `L13.LeanLratVerdict, `L13.forces_of_budget69)]
  for (leaf, accept, bridge) in names do
    let name := Name.str `L13 leaf
    let some (.thmInfo thm) := dest.get? name | throw (IO.userError s!"missing theorem {name}")
    let expected ← specialize template.type accept
    unless expected == thm.type do throw (IO.userError s!"serialized type mismatch for {name}")
    let uses := thm.value.getUsedConstantsAsSet
    for required in [bridge, `E302ZZ.Final.excludes_69] do
      unless uses.contains required do throw (IO.userError s!"missing direct proof {required} in {name}")
    IO.println s!"{name}: four-premise type matches {bridgeName} and directly uses {bridge} and E302ZZ.Final.excludes_69"
  return 0
