import Split.Final246
open Lean
#eval show CoreM Unit from do
  for m in (← getEnv).header.moduleNames do IO.println s!"MOD {m}"
