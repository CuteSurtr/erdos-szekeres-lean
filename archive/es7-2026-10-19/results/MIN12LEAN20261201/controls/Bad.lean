import Minimal12
open Minimal12
-- must fail: the table that omits the label 0 does not give all the signs (its entry for the label 0 is a dummy)
example : ∀ i j k : Fin 12, sg (det (rel 0 i) (rel 0 j) (rel 0 k)) = chi i j k := by decide +kernel
