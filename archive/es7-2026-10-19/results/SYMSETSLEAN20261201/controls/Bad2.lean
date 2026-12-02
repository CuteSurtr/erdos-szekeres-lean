import SymSets.Check.C0
open SymSets
-- must fail: a set whose rows are not closed under the rotation (one row of another orbit's size replaced)
example : ({ d0 with rows := d0.rows.set 1 [0, 16383, 0, 0, 0] } : Dat).ok 16 4 = true := by decide +kernel
