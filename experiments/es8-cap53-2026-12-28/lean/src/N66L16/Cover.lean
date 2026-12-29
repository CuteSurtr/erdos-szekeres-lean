import N66L16.MinList
import N66L16.Formula

/-!
# N66L16.Cover: checks for the rows

`minOk`: every minimal row passes November's certificate check `chkRows` (template map, mirrored map, core, cycle).
`coverOk`: every one of the 15,648 rows contains the minimal row that `rowWit` names.
-/

namespace N66L16
open N66R15Chk

/-- The states of a mask as numbers, ascending. -/
def natStates (m : Nat) : List Nat := (List.range 70).filter fun s => m.testBit s

def minOk (ch : List Nat × List RC) : Bool := chkRows (ch.1.map natStates) ch.2

/-- Minimal row number i (chunks of 100). -/
def minAt (i : Nat) : Option Nat := (minChunks[i / 100]?).bind fun ch => ch.1[i % 100]?

def coverRow (m i : Nat) : Bool :=
  match minAt i with
  | some m' => decide (m' &&& m = m')
  | none => false

def coverOk : List Nat → List Nat → Bool
  | m :: ms, i :: is => coverRow m i && coverOk ms is
  | [], [] => true
  | _, _ => false

end N66L16
