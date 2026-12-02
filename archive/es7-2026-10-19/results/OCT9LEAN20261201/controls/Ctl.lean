import Oct9.Main
open ErdosSzekeres ErdosSzekeres.LayerLemma EncB.Geo Oct9
-- the 38 cubes
example : cubes.length = 38 := by decide
example : cubes.head? = some ⟨3, 13, 0⟩ ∧ cubes.getLast? = some ⟨4, 15, 12⟩ := by decide
-- every text parses (the hypotheses are not vacuous for a syntactic reason)
example (q : Cube) : ∃ nv G, EncB.parseDimacs (textOf 8 9 16 (clausesOf q)) = some (nv, G) := ⟨_, _, EncB.parseDimacs_renderCube_nil _ _ encodeOf_wf⟩
-- the rotation by 45 degrees with a real numeral
example (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) (hinv : Invariant (rotAbout c (2 * Real.pi / 8)) T) (hno : ¬HasConvexNGon 9 T)
    (L : PolarLabelling 8 16 T c) : NotMonotone L 3 13 := ((oct9 V hgp hcard (by exact_mod_cast hinv) hno).2 L).1
-- Theorems 1 and 2 of the record (layers 1 to 15, 2 to 14) are weaker
example (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) (hno : ¬HasConvexNGon 9 T)
    (L : PolarLabelling 8 16 T c) : NotMonotone L 1 15 ∧ NotMonotone L 2 14 :=
  let h := ((oct9 V hgp hcard hinv hno).2 L).1
  ⟨h.mono (by norm_num) (by norm_num), h.mono (by norm_num) (by norm_num)⟩
-- signs on cells: three consecutive vertices of one octagon turn left; a vertex of layer 3 is left of the edge (0,0)(0,1) in sector 2, undetermined in sector 0 (nesting is a separate family)
example : cellSg [] [] (0, 0) (0, 1) (0, 2) = (true, false) := by decide
example : cellSg [3] [] (0, 0) (0, 1) (3, 2) = (true, false) := by decide
example : cellSg [3] [] (0, 1) (0, 0) (3, 2) = (false, true) := by decide
example : cellSg [3] [] (0, 0) (0, 1) (3, 0) = (false, false) := by decide
example : cellSg [3, 5] [7] (3, 0) (5, 3) (7, 5) = (true, false) := by decide
