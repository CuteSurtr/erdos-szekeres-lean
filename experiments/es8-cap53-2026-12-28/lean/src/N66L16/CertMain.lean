import Std.Data.HashMap
import N66L16.Print

/-! l16cert I FILE [I FILE ...]: for every pair, FILE is a certificate (DIMACS) of leaf I. The program looks up a descriptor for every clause (untrusted
search), evaluates `certOk` and compares `render nv L` with the bytes of FILE; `CERT_BOUND` is printed only if both succeed. -/

open N66E15
open N66L16

def key (cl : List Int) : List Int := (cl.toArray.qsort (· < ·)).toList

def readCnf (txt : String) : Option (Nat × List (List Int)) := do
  match (txt.splitOn "\n") with
  | h :: ls =>
    let ["p", "cnf", nv, _] := h.splitOn " " | none
    let L ← (ls.filter (· ≠ "")).mapM fun l => do
      let w ← (l.splitOn " ").mapM String.toInt?
      if w.getLast? = some 0 then some w.dropLast else none
    return (← nv.toNat?, L)
  | [] => none

def perms : List α → List (List α)
  | [] => [[]]
  | x :: xs => (perms xs).flatMap fun p => (List.range (p.length + 1)).map fun i => p.take i ++ x :: p.drop i

def findQuad (k : List Int) (g : List (Fin 70)) : Option Desc :=
  (perms g).findSome? fun p => match p with
    | [a, b, c, d] => if okQuad a b c d then
        ((quadClauses a b c d).findIdx? fun s => key (toDimacs16 (lift s)) == k).map (.q a b c d ·) else none
    | _ => none

def main (args : List String) : IO UInt32 := do
  let sel0 : Int := num16 (.old (.sel 0))
  let mut m : Std.HashMap (List Int) Desc := Std.HashMap.emptyWithCapacity 1600000
  let mut i := 0
  for s in eagerArr16 do
    m := m.insert (key (toDimacs16 (lift s))) (.e i); i := i + 1
  i := 0
  for s in tailArr16 do
    m := m.insert (key (toDimacs16 s)) (.t i); i := i + 1
  let mut bad : UInt32 := 0
  let mut a := args
  repeat
    match a with
    | idx :: file :: rest =>
      a := rest
      let some c := tree609.leaves[idx.toNat!]? | IO.println s!"{file} no such leaf"; bad := 1; continue
      let txt ← IO.FS.readFile file
      let some (nv, L) := readCnf txt | IO.println s!"{file} not read"; bad := 1; continue
      let us := (unitS c).map fun s => key (toDimacs16 s)
      let ds? := L.mapM fun cl =>
        let k := key cl
        match us.idxOf? k with
        | some j => some (N66L16.Desc.u j)
        | none => match m[k]? with
          | some d => some d
          | none => findQuad k (cl.filterMap fun l => if l ≤ -sel0 && -sel0 - l < 70 then some (toF (-sel0 - l).toNat) else none)
      let some ds := ds? | IO.println s!"{file} a clause is not in the frozen formula of leaf {idx}"; bad := 1; continue
      let n := fun (p : Desc → Bool) => (ds.filter p).length
      let moved := ((ds.zip L).filter fun p => match clauseAt c p.1 with | some s => toDimacs16 s != p.2 | none => true).length
      let ok := certOk c nv ds L && EncB.render nv L == txt
      IO.println s!"{file} leaf {idx} nv {nv} clauses {L.length} eager {n (· matches .e _)} quad {n (· matches .q ..)} units {n (· matches .u _)} rows+tail {n (· matches .t _)} other literal order {moved} {if ok then "CERT_BOUND" else "FAILED"}"
      if !ok then bad := 1
    | _ => break
  return bad
where toF (n : Nat) : Fin 70 := ⟨n % 70, Nat.mod_lt _ (by decide)⟩
