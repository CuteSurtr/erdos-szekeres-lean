import Ang.Enc2

/-!
# The half-turn instance: 34 points, 17 pairs, no convex heptagon
-/

namespace Ang
open EncB HT

/-- 34 points, rotation `q ↦ q + 17`; `[p q] > 0` iff `q` is one of the 16 labels after `p`. -/
def half : Par where
  n := 34
  t := 17
  m := 2
  K := 7
  pos := fun p q => let d := (q + 34 - p) % 34; decide (0 < d) && decide (d < 17)

/-- Size of the marking array for the codes. -/
def halfBound : Nat := (5 * 7 + 1) * 34 * 34 * 34 * 34 + 2

/-- The base formula (chains around the centre start with four vertices in the first sector). -/
def halfBase : List (List Int) := half.baseCl2 4 4

/-- The hull shapes: two or three lines, the first is line 0. -/
def hullShapes : List (List Nat) := ((combos 1 1 17) ++ (combos 2 1 17)).map (0 :: ·)

/-- Top cover: the hull edges of the whole set, the hull vertex 0, and no hull shape. -/
def topCover : List (List Int) :=
  halfBase ++ half.edgeCl [] ++ half.startCl ++ hullShapes.map half.notLayer

/-- The second layers inside a parallelogram hull `0, a`. -/
def secondLayers (a : Nat) : List (List Nat) :=
  ((combos 2 1 17) ++ (combos 3 1 17)).filter fun L => !(L.contains a)

/-- Second cover of the parallelogram hull `0, a`. -/
def secondCover (a : Nat) : List (List Int) :=
  halfBase ++ half.layerUnits [] [0, a] ++ half.edgeCl [0, a] ++ (secondLayers a).map half.notLayer

/-- A piece of the parallelogram hull `0, a`. -/
def secondPiece (a : Nat) (L : List Nat) : List (List Int) :=
  halfBase ++ half.layerUnits [] [0, a] ++ half.layerUnits [0, a] L

/-- A hexagonal hull. -/
def hexPiece (L : List Nat) : List (List Int) := halfBase ++ half.layerUnits [] L

end Ang
