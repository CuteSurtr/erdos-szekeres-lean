import E3.Main

open Std.Sat

-- Negative control: satisfiable formula `[[1, 2]]` is NOT `CNF.Unsat`
def satCnf : CNF Nat := [[(0, true), (1, true)]]

example : satCnf.Unsat := by
  intro a
  simp [satCnf, CNF.eval, CNF.Clause.eval]
