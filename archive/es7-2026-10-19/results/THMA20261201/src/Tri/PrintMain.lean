import Tri.Texts

/-!
# The executable `tri33`: prints the texts of the verdict hypotheses `TextsOk d`

Every text is `textT triBound` of exactly the clause list of the theorem (`topCover`, `jobCl x` for the `i`-th entry `x` of
`triJobs d`). Built with the Lean compiler (trust item E4).
-/

open Tri HT EncB

def emit (path : String) (cls : List (List Int)) : IO UInt32 := do
  IO.FS.writeFile path (textT triBound cls)
  return 0

def nameOf (x : Bool × List (List Nat)) : String :=
  (if x.1 then "cover" else "node") ++ "_" ++ "_".intercalate (x.2.map fun L => "-".intercalate (L.map toString))

def main (args : List String) : IO UInt32 := do
  match args with
  | ["list", d] =>
    IO.println "top"
    for (x, i) in (triJobs d.toNat!).zipIdx do
      IO.println s!"job {i} {nameOf x}"
    return 0
  | ["top", path] => emit path topCover
  | ["job", d, i, path] =>
    match (triJobs d.toNat!)[i.toNat!]? with
    | some x => emit path (jobCl x)
    | none => return 2
  | _ => IO.eprintln "usage: tri33 list d | top PATH | job d i PATH"; return 1
