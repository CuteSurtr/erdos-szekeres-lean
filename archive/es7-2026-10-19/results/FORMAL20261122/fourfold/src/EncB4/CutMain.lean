import EncB4.CutCompose

/-!
# The executable `cut478`: prints the text of `EncB.Cut4.cutText`

`cut478` writes exactly `cnfText encCut []` to stdout. With argument `stats` it prints clause counts to stderr and the
number of cuts by kind (informational only; no theorem depends on it). Built with the Lean compiler (trust item E4).
-/

def main (args : List String) : IO UInt32 := do
  if args.contains "stats" then
    let gp := EncB.Cut4.gpData.length
    let bq := EncB.Cut4.bqData.length
    IO.eprintln s!"gp cuts {gp}, bq cuts {bq}, base clauses {(EncB.genCoded 4 7 8).length}"
  let out ← IO.getStdout
  out.putStr EncB.Cut4.cutText
  return 0
