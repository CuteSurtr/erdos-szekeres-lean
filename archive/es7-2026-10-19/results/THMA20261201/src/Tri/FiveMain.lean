import Tri.Five
open Tri HT EncB
/-- Prints the text of the fivefold formula. -/
def main (args : List String) : IO UInt32 := do
  match args with
  | ["five", path] => IO.FS.writeFile path (textT fiveBound fiveAll); return 0
  | _ => IO.eprintln "usage: five35 five PATH"; return 1
