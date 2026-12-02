import Oct9.Defs
open Oct9
-- must fail: the opposite sign
example : cellSg [] [] (0, 0) (0, 1) (0, 2) = (false, true) := by decide
