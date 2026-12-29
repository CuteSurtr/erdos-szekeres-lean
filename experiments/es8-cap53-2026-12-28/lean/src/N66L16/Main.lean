import EncB.Render
import N66L16.Formula

/-! l16print: prints the frozen formula from the Lean definitions.
  tail | units I | leaves | full I  (full: the whole text of leaf I, streamed: header, eager stream, 12 clauses of every `okQuad` quadruple in the order of `perm4`, units, tail) -/

open N66E15 N66L16

def flushAt : Nat := 1 <<< 20

def stream (out : IO.FS.Stream) (buf : String) (cls : List (List Int)) : IO String := do
  let mut b := buf
  for cl in cls do
    b := EncB.pushClauseR b cl
    if b.utf8ByteSize ≥ flushAt then
      out.putStr b
      b := ""
  return b

def main (args : List String) : IO UInt32 := do
  let out ← IO.getStdout
  let err ← IO.getStderr
  let tl := fun (_ : Unit) => (rowS R16 ++ tailS).map toDimacs16
  match args with
  | ["tail"] => out.putStr (← stream out "" (tl ())); return 0
  | ["leaves"] =>
    let mut i := 0
    for c in tree609.leaves do
      out.putStrLn s!"{i}\t{",".intercalate (c.map fun z => s!"{z.1.val}:{if z.2 then 1 else 0}")}"
      i := i + 1
    return 0
  | ["units", idx] =>
    let some c := tree609.leaves[idx.toNat!]? | return 1
    out.putStr (← stream out "" ((unitS c).map toDimacs16)); return 0
  | ["full", idx] =>
    let some c := tree609.leaves[idx.toNat!]? | return 1
    let mut nq := 0
    for a in fr70 do for b in fr70 do for c' in fr70 do for d in fr70 do
      if okQuad a b c' d then nq := nq + 1
    let parts := [pairClauses, posClauses, threshClauses, tripleClauses, ceueClauses]
    let mut ne := 0
    for p in parts do ne := ne + (p ()).length
    let t := tl ()
    let u := (unitS c).map toDimacs16
    out.putStr (EncB.headerR nvHeader16 (ne + 12 * nq + u.length + t.length))
    let mut b := ""
    for p in parts do
      for cl in p () do
        b := EncB.pushClauseR b (toDimacs16 (lift cl))
        if b.utf8ByteSize ≥ flushAt then
          out.putStr b
          b := ""
    for a in fr70 do for b' in fr70 do for c' in fr70 do for d in fr70 do
      if okQuad a b' c' d then
        b ← stream out b ((quadClauses a b' c' d).map fun cl => toDimacs16 (lift cl))
    b ← stream out b u
    b ← stream out b t
    out.putStr b
    err.putStrLn s!"leaf {idx} eager {ne} quadruples {nq} units {u.length} tail {t.length}"
    return 0
  | _ => err.putStrLn "usage: l16print tail | leaves | units I | full I"; return 2
