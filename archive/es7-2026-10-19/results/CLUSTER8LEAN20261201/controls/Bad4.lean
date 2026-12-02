import Cluster8.Rup
open Cluster8
-- must fail: a step that may only use the formula clauses before it (no learned clause)
example : rup nF 256 (negM 64 (lcAt 7625) 0) (hcAt 7625) = true := by decide +kernel
