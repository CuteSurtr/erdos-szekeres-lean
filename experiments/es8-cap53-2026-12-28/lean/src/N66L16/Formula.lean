import N66L16.Tail
import N66L16.RowList
import N66L16.Tree

/-!
# N66L16.Formula: the frozen formula of a leaf (Std-only)

`p cnf 1647530 NC`, geometry (eager stream, then all quadruple clauses), units (states 0 and 1, literals of the leaf),
rows, counter, colour-exchange block, mirror block: `fullCnf16 R16 c` in this order is the frozen text of the leaf `c`.
-/

namespace N66L16
open N66E15

/-- The states of a bit mask, in ascending order. -/
def statesOf (m : Nat) : List (Fin 70) := fr70.filter fun s => m.testBit s.val

/-- The 15,648 rows. -/
def R16 : List (List (Fin 70)) := rowMasks.map statesOf

/-- Units, rows and tail of the leaf `c`. -/
def unitS (c : Cube) : List (List Lit) := (fixedUnits ++ c.map cubeUnit).map lift
def rowS (R : List (List (Fin 70))) : List (List Lit) := (R.map rowClause).map lift

/-- The part of the formula that is the same in every leaf. -/
noncomputable def baseS16 (R : List (List (Fin 70))) : List (List Lit) :=
  (eagerStream () ++ quadStream ++ fixedUnits ++ R.map rowClause).map lift ++ tailS

/-- **The formula of the leaf `c`**, in the frozen order. -/
noncomputable def fullS16 (R : List (List (Fin 70))) (c : Cube) : List (List Lit) :=
  (eagerStream () ++ quadStream).map lift ++ unitS c ++ rowS R ++ tailS

noncomputable def fullCnf16 (R : List (List (Fin 70))) (c : Cube) : List (List Int) := (fullS16 R c).map toDimacs16

/-- **The verdicts of a split tree**: the formula of every leaf is unsatisfiable. -/
def LeavesUnsat (t : SplitTree) : Prop := ∀ c ∈ t.leaves, ¬ EncB.DimacsSatisfiable (fullCnf16 R16 c)

end N66L16
