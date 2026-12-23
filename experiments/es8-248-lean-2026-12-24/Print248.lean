import OneLetter.Formula
import B5Text.Formulas
import LockPts.Text
import SixPts.Text
import Five.Text

/-! `lean --run Print248.lean DIR NAME…`: write the texts with these names (as in `evidence/verdicts248.tsv`) to `DIR/NAME.cnf`.
`small` stands for the four label formulas and the five lock formulas. A five-row text has about 39 MB. -/

def small : List (String × String) :=
  [(2, 13), (3, 17), (4, 20), (5, 22)].map (fun (k, m) => (s!"label_k{k}_m{m}", (OneLetter.Enc.cnf k m).dimacs)) ++
  [("lockText", LockPts.lockText), ("ll", SixPts.ll.text), ("ml", SixPts.ml.text), ("l4m2", Five.l4m2), ("l3m3", Five.l3m3)]

def signs (cores : List Nat) (s : String) : List (Nat × Bool) := cores.zip (s.toList.map (· == '1'))

def main (args : List String) : IO UInt32 := do
  let dir :: names := args | throw (IO.userError "Print248.lean DIR NAME…")
  for n in names do
    if n == "small" then for (f, t) in small do IO.FS.writeFile s!"{dir}/{f}.cnf" t
    else if n.startsWith "sq302_" && n.length == 10 then
      IO.FS.writeFile s!"{dir}/{n}.cnf" (B5Text.cube4 (signs B5Text.cores4 (n.drop 6))).dimacs
    else if n.startsWith "c5_" && n.length == 11 then
      IO.FS.writeFile s!"{dir}/{n}.cnf" (B5Text.cube5 (signs B5Text.cores5 (n.drop 3))).dimacs
    else throw (IO.userError s!"unknown name {n}")
  return 0
