import SymSets.Main
open SymSets
-- the invariant of a list does not depend on the order of the list, and changes when the orientation test is reversed
example : invL d0.op d0.L.reverse = invL d0.op d0.L := by decide +kernel
example : invL d0.op d0.L ≠ invL d0.on d0.L := by decide +kernel
-- a point outside the list changes it
example : invL d0.op (d0.L.drop 1) ≠ invL d0.op d0.L := by decide +kernel
