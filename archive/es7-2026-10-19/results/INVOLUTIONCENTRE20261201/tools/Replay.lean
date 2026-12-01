import Lean.Replay
import Lean.Util.Path

/-! Replays compiled modules through the kernel: every declaration of the module is sent to the kernel again, on top of the
environment of its imports.  usage: lean --run Replay.lean Module1 Module2 ...  (LEAN_PATH as for compiling) -/

open Lean

unsafe def replayModule (module : Name) : IO Nat := do
  let mFile ← findOLean module
  let (mod, _) ← readModuleData mFile
  let env ← importModules mod.imports {} 0
  let mut newConstants : Std.HashMap Name ConstantInfo := {}
  for name in mod.constNames, ci in mod.constants do
    newConstants := newConstants.insert name ci
  let _ ← env.replay newConstants
  return mod.constNames.size

unsafe def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  for a in args do
    let n ← replayModule a.toName
    IO.println s!"replayed {a}: {n} constants"
  return 0
