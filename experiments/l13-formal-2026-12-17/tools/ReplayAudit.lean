import Lean.Elab.Frontend
import Lean.Replay
import Lean.Util.CollectAxioms

/-! Elaborate a source and replay its declarations and a sibling module in one shared import.
The sibling must be absent, and its actual imports must all be present before the replay. -/

open Lean

private def progress (s : String) : IO Unit := do
  IO.println s
  (← IO.getStdout).flush

private unsafe def replayFile (env : Environment) (mod : Name) (path : System.FilePath) :
    IO (Environment × Array Name) := do
  let (data, _) ← readModuleData path
  for dep in data.imports do
    unless env.header.moduleNames.contains dep.module do
      throw (IO.userError s!"missing direct import {dep.module} of {mod}")
  let mut decls : Std.HashMap Name ConstantInfo := {}
  for (n, info) in data.constNames.zip data.constants do
    if (env.find? n).isSome || info.isAxiom || info.isUnsafe || info.isPartial then
      throw (IO.userError s!"unexpected declaration {n}")
    decls := decls.insert n info
  let replayed ← env.replay decls
  unless decls.toList.all (fun (n, _) ↦ (replayed.find? n).isSome) do
    throw (IO.userError s!"kernel replay omitted a declaration of {mod}")
  progress s!"{mod} constants {decls.size} axioms #[] not-added(safe) [] unsafe/partial []"
  return (replayed, data.constNames)

unsafe def main (args : List String) : IO UInt32 := do
  let mod :: source :: output :: sibling :: targets := args
    | throw (IO.userError "expected module, source, output, sibling or dash, and targets")
  if targets.isEmpty then throw (IO.userError "expected at least one theorem")
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let moduleName := mod.toName
  let ctx := Parser.mkInputContext (← IO.FS.readFile source) source
  let (header, ps, msgs) ← Parser.parseHeader ctx
  let opts := Elab.async.set {} false
  let (base, msgs) ← Elab.processHeader header opts msgs ctx (trustLevel := 0) (mainModule := moduleName)
  for msg in msgs.toList do progress (← msg.toString)
  if msgs.hasErrors then return 1
  progress s!"Imported {base.header.moduleNames.size} modules with trustLevel 0"
  let st ← Elab.IO.processCommands ctx ps (Elab.Command.mkState base msgs opts)
  for msg in st.commandState.messages.toList do progress (← msg.toString)
  if st.commandState.messages.hasErrors then return 1
  writeModule st.commandState.env output
  progress s!"Elaborated {mod}"
  let (checked, newNames) ← replayFile base moduleName output
  let mut names := newNames
  let mut env := checked
  if sibling != "-" then
    let (e, ns) ← replayFile env sibling.toName (← findOLean sibling.toName)
    env := e
    names := names ++ ns
  let mut state : CollectAxioms.State := {}
  let allowed := [`propext, `Classical.choice, `Quot.sound]
  for target in targets do
    let n := target.toName
    unless names.contains n && (env.find? n matches some (.thmInfo _)) do
      throw (IO.userError s!"missing replayed theorem {n}")
    let (_, st) := ((CollectAxioms.collect n).run env).run state
    state := st
    unless state.axioms.toList.all allowed.contains do
      throw (IO.userError s!"unexpected axiom union {state.axioms}")
    progress s!"Through {n}: visited {state.visited.size} constants, axiom union {state.axioms}"
  return 0
