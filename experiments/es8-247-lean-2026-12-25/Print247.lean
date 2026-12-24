import Ends.TableL1
import Ends.TableL2
import Ends.TableL4
import Ends.TableU

/-! `DIR=… lean Print247.lean`: write the 43 new texts to `DIR/NAME.cnf`, with the names of `evidence/verdicts247.tsv`. -/

open Ends

def groups : List Group :=
  [TableL1.L2, TableL1.L3, TableL1.L4, TableL1.G1p1, TableL1.L5, TableL1.L6, TableL1.L7, TableL1.L9, TableL1.L10] ++
  [TableL2.L12, TableL2.L13, TableL2.L14, TableL2.L15, TableL2.L16, TableL2.L17, TableL2.L18, TableL2.L19, TableL2.L20, TableL2.L21] ++
  [TableL4.L24, TableL4.L25, TableL4.L26, TableL4.L27, TableL4.L28] ++
  [TableU.U02, TableU.U03, TableU.U05, TableU.U06, TableU.U07, TableU.U08, TableU.U09, TableU.U10, TableU.U11, TableU.U12, TableU.U13, TableU.U14, TableU.U15, TableU.U16, TableU.U17, TableU.U18, TableU.U23, TableU.U26, TableU.U28]

#eval show IO Unit from do
  let some dir ← IO.getEnv "DIR" | throw (IO.userError "set DIR")
  for g in groups do
    let [t] := g.ts | throw (IO.userError s!"{g.name}: not one text")
    IO.FS.writeFile s!"{dir}/{g.name}.cnf" (g.text t)
  IO.println s!"{groups.length} texts"
