import Minimal12
open Minimal12
-- must fail: one flipped comparison (terms exchanged) is not accepted by the row check
example : rowOk (0, 1, 2, 3, 7, 2, 1) = true := by decide +kernel
