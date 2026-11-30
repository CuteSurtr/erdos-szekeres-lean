import LratS.Stream

/-!
# The executable `lrats`: `lrats CNF < PROOF.lrat`

The CNF file is read with `EncB.parseDimacs`, the reader of the verdict hypotheses.
-/

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf] =>
    let text ← IO.FS.readFile cnf
    LratS.checkText cnf text (← IO.getStdin)
  | _ => IO.eprintln "usage: lrats CNF < PROOF.lrat"; return 2
