import Tri.Texts
import Tri.Five
/-!
Controls of the threefold encoder definitions (kernel evaluation on small data).
-/
open Tri EncB HT Ang
-- brackets: known up to a third of a turn, unknown up to two thirds
example : tri33.kn 0 11 = some true ∧ tri33.kn 0 12 = none ∧ tri33.kn 0 21 = none ∧ tri33.kn 0 22 = some false ∧
    tri33.kn 30 5 = some true := by decide +kernel
-- an unknown bracket and its reverse have opposite literals; rotated images share the variable
example : tri33.oLit 0 15 = -(tri33.oLit 15 0) ∧ tri33.oLit 0 15 = tri33.oLit 11 26 ∧ tri33.oLit 0 15 ≠ 1 ∧
    tri33.oLit 0 15 ≠ -1 := by decide +kernel
-- triples: rotated images share the variable, a swap changes the sign, different orbits differ
example : tri33.triLit 1 4 9 = tri33.triLit 12 15 20 ∧ tri33.triLit 4 1 9 = -(tri33.triLit 1 4 9) ∧
    tri33.triLit 1 4 9 ≠ tri33.triLit 1 4 10 := by decide +kernel
-- a regular triangle is counterclockwise by its definition
example : tri33.triLit 0 11 22 = 1 := by decide +kernel
-- layer edges
example : tri33.layerEdges [0, 5] = [(0, 5), (5, 11)] := by decide
-- numbers of texts
example : (triJobs 0).length = 161 ∧ (triJobs 1).length = 386 := by decide +kernel
