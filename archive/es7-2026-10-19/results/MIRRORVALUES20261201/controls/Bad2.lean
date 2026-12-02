import MirrorValues.Main
open MirrorValues LeanLB
-- must fail: the 12-point set has convex pentagons
example : checkAll 3 [(107, 2), (108, 3), (110, 4), (116, 6), (132, 10), (25, 2), (24, 3), (22, 4), (16, 6), (0, 10), (66, 1), (66, 0)] = true := by
  decide +kernel
