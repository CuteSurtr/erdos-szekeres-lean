import Ang.Compose

/-!
# The executable `ht34`: prints the texts of the verdict hypotheses `HalfVerdicts`

Every text is `textOf halfBound` of exactly the clause list of the theorem; `piece` and `hex` index the lists `canonSecond a`
and `canonHex` of the theorem. Built with the Lean compiler (trust item E4).
-/

open Ang HT EncB

def emit (path : String) (cls : List (List Int)) : IO UInt32 := do
  IO.FS.writeFile path (textOf halfBound cls)
  return 0

def main (args : List String) : IO UInt32 := do
  match args with
  | ["counts"] =>
    IO.println s!"top 1"
    IO.println s!"cover {(rng 1 9).length}"
    for a in rng 1 9 do
      IO.println s!"piece {a} {(canonSecond a).length}"
    IO.println s!"hex {canonHex.length}"
    return 0
  | ["list"] =>
    IO.println "top"
    for a in rng 1 9 do
      IO.println s!"cover {a}"
    for a in rng 1 9 do
      for (L, i) in (canonSecond a).zipIdx do
        IO.println s!"piece {a} {i} {"-".intercalate (L.map toString)}"
    for (L, i) in canonHex.zipIdx do
      IO.println s!"hex {i} {"-".intercalate (L.map toString)}"
    return 0
  | ["top", path] => emit path topCover
  | ["cover", a, path] =>
    if a.toNat! ∈ rng 1 9 then emit path (secondCover a.toNat!) else return 2
  | ["piece", a, i, path] =>
    match (canonSecond a.toNat!)[i.toNat!]? with
    | some L => if a.toNat! ∈ rng 1 9 then emit path (secondPiece a.toNat! L) else return 2
    | none => return 2
  | ["hex", i, path] =>
    match canonHex[i.toNat!]? with
    | some L => emit path (hexPiece L)
    | none => return 2
  | _ => IO.eprintln "usage: ht34 counts | list | top PATH | cover a PATH | piece a i PATH | hex i PATH"; return 1
