import Ang.Compose
/-!
Controls of the encoder definitions (kernel evaluation on small data).
-/
open Ang EncB HT
-- signs of the brackets
example : half.pos 0 16 = true ∧ half.pos 0 17 = false ∧ half.pos 17 0 = false ∧ half.pos 20 2 = true ∧ half.pos 20 3 = false := by decide
-- triples whose closed triangle contains the centre are the constant
example : half.triLit 0 12 24 = 1 ∧ half.triLit 12 0 24 = -1 ∧ half.triLit 0 5 17 = 1 := by decide +kernel
-- a triple and its half-turn image share the variable; a swap changes the sign
example : half.triLit 1 5 9 = half.triLit 18 22 26 ∧ half.triLit 5 1 9 = -(half.triLit 1 5 9) := by decide +kernel
-- different orbits get different variables
example : half.triLit 1 5 9 ≠ half.triLit 1 5 10 := by decide +kernel
-- layer edges
example : half.layerEdges [0, 5, 9] = [(0, 5), (5, 9), (9, 17)] := by decide
-- numbers of pieces
example : (canonSecond 3).length = 287 ∧ canonHex.length = 40 ∧ hullShapes.length = 136 := by decide +kernel
