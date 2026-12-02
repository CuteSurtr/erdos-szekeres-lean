import Minimal12
open Minimal12
-- must fail: without its first row the product certificate does not cancel
example : ((rows.drop 1).flatMap fun r => keys r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 r.2.2.2.2.2.1).Perm
    ((rows.drop 1).flatMap fun r => keys r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 r.2.2.2.2.2.2) := by decide +kernel
