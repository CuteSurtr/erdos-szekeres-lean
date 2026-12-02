import Oct9.Defs

/-!
# The executable `oct9 LO HI R`: prints `textOf 8 9 16 (clausesOf ⟨LO, HI, R⟩)`
-/

def main (args : List String) : IO UInt32 := do
  match args.map String.toNat? with
  | [some lo, some hi, some r] =>
    let out ← IO.getStdout
    out.putStr (Oct9.textOf 8 9 16 (Oct9.clausesOf ⟨lo, hi, r⟩))
    return 0
  | _ => IO.eprintln "usage: oct9 LO HI R"; return 1
