import Tri.Texts
import Tri.Five
import LratS.Stream

/-!
# The executable `tri33check`: checks a proof of a threefold or fivefold verdict text without any CNF file

`tri33check top | job d i | five < PROOF.lrat` computes the text of the theorem's hypothesis in memory and checks the LRAT proof
on standard input with `LratS` (proved sound in Lean): the verdict line is printed only with a proof of `TextUnsat`.
-/

open Tri HT EncB

def main (args : List String) : IO UInt32 := do
  match args with
  | ["top"] => LratS.checkText "top" (textT triBound topCover) (← IO.getStdin)
  | ["job", d, i] =>
    match (triJobs d.toNat!)[i.toNat!]? with
    | some x => LratS.checkText s!"job {d} {i} {x}" (textT triBound (jobCl x)) (← IO.getStdin)
    | none => return 2
  | ["five"] => LratS.checkText "five" (textT fiveBound fiveAll) (← IO.getStdin)
  | _ => IO.eprintln "usage: tri33check top | job d i | five < PROOF.lrat"; return 1
