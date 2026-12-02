import Central.Main
open Central LeanLB
-- must fail: the 16 points have convex pentagons
example : checkAll 3 natK6 = true := by decide +kernel
