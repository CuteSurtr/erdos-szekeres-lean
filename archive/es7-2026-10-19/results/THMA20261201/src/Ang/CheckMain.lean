import Ang.Compose
import LratS.Stream

/-!
# The executable `ht34check`: checks a proof of a verdict text of `HalfVerdicts` without any CNF file

`ht34check KIND … < PROOF.lrat` computes the text of the theorem's hypothesis in memory and checks the LRAT proof on standard
input with `LratS` (proved sound in Lean): the verdict line is printed only with a proof of `TextUnsat (textOf halfBound …)`.
Trust: the Lean compiler and runtime; no DIMACS file, hash or external checker is involved.
-/

open Ang HT EncB

def check (tag : String) (cls : List (List Int)) : IO UInt32 := do
  LratS.checkText tag (textOf halfBound cls) (← IO.getStdin)

def main (args : List String) : IO UInt32 := do
  match args with
  | ["top"] => check "top" topCover
  | ["cover", a] =>
    if a.toNat! ∈ rng 1 9 then check s!"cover {a}" (secondCover a.toNat!) else return 2
  | ["piece", a, i] =>
    match (canonSecond a.toNat!)[i.toNat!]? with
    | some L => if a.toNat! ∈ rng 1 9 then check s!"piece {a} {i} {L}" (secondPiece a.toNat! L) else return 2
    | none => return 2
  | ["hex", i] =>
    match canonHex[i.toNat!]? with
    | some L => check s!"hex {i} {L}" (hexPiece L)
    | none => return 2
  | _ => IO.eprintln "usage: ht34check top | cover a | piece a i | hex i < PROOF.lrat"; return 1
