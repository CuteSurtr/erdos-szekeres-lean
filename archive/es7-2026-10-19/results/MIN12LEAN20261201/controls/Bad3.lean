import Minimal12
open Minimal12
-- must fail: not every six labels contain a listed interior-point circuit (the outer layer does not)
example : allHit 12 6 [] = true := by decide +kernel
