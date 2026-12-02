import SymSets.Check.C0
open SymSets
-- must fail: the sets do have five points in convex position
example : d0.ok 16 3 = true := by decide +kernel
