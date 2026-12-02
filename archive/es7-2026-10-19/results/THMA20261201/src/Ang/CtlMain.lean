import Ang.Enc

/-! Control: the same encoder at 32 points (16 pairs); the base formula with hull edges must be satisfiable. -/

open Ang HT EncB

def half32 : Par where
  n := 32
  t := 16
  m := 2
  K := 7
  pos := fun p q => let d := (q + 32 - p) % 32; decide (0 < d) && decide (d < 16)

def main (args : List String) : IO UInt32 := do
  match args with
  | ["base32", path] =>
    IO.FS.writeFile path (textOf ((5 * 7 + 1) * 32 * 32 * 32 * 32 + 2) (half32.baseCl 4 ++ half32.edgeCl [] ++ half32.startCl))
    return 0
  | _ => IO.eprintln "usage: htctl base32 PATH"; return 1
