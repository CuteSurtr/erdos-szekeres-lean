import Minimal12
open Minimal12
-- the sign table equals the table of the note in every column that contains the triple
example : ∀ c : Fin 4, ∀ i j k : Fin 12, i.val ≠ c.val → j.val ≠ c.val → k.val ≠ c.val →
    sg (det (pt c.val i) (pt c.val j) (pt c.val k)) = chi i j k := by decide +kernel
-- 111 interior-point circuits, and all of them are listed
example : circ.length = 111 := by decide
-- the signs are not constant, and a transposed row is rejected
example : chi 0 1 2 ≠ chi 1 0 2 := by decide +kernel
