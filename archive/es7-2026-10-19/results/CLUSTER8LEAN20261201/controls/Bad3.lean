import Cluster8.Rup
open Cluster8
-- must fail: a formula clause with another descriptor
example : eqL (digs 64 (fcAt 100)) (clause (unD (descAt 101))) = true := by decide +kernel
