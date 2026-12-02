import Ang.Checks
open Ang
-- must fail: a second layer that is not canonical and whose reflection is claimed canonical with the wrong axis
example : matchRefl 3 [1, 4] (reflL 4 [1, 4]) = true := by decide
