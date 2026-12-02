import Oct9.Defs

/-! E1 test (2 Dec): the same `main` as `Oct9/CubeMain.lean`, run by `lean --run`, so the definitions of the imported modules are
executed by Lean's interpreter (their IR in the .olean files), not by the compiled executable. The SHA-256 of the output is compared
with the ledger's. -/

def main (args : List String) : IO UInt32 := do
  match args.map String.toNat? with
  | [some lo, some hi, some r] =>
    let out ← IO.getStdout
    out.putStr (Oct9.textOf 8 9 16 (Oct9.clausesOf ⟨lo, hi, r⟩))
    return 0
  | _ => IO.eprintln "usage: E1run LO HI R"; return 1
