import Cluster8.Rup
open Cluster8
-- must fail: the last step (the empty clause) with its first hint left out
example : rup (nF + 7625) 256 (negM 64 (lcAt 7625) 0) (hcAt 7625 / 16384) = true := by decide +kernel
