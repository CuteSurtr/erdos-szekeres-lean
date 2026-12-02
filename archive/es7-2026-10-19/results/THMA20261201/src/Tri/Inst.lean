import Tri.Enc

/-!
# The threefold instance: 33 points, 11 orbits, no convex heptagon
-/

namespace Tri
open EncB HT Ang

/-- 33 points, rotation `q ↦ q + 11`; the bracket `[a b]` is known for differences up to 11 (a third of a turn) and from 22 on. -/
def tri33 : Par where
  n := 33
  t := 11
  m := 3
  K := 7
  kn := fun a b =>
    let d := (b + 33 - a) % 33
    if d = 0 then some false else if d ≤ 11 then some true else if 22 ≤ d then some false else none

/-- Size of the marking array for the codes. -/
def triBound : Nat := (5 * 7 + 2) * 33 * 33 * 33 * 33 + 2

/-- The base formula. -/
def triBase : List (List Int) := tri33.baseCl 3

/-- The hull shapes: a triangle or a hexagon with the orbit 0. -/
def hullShapes : List (List Nat) := ((combos 0 1 11) ++ (combos 1 1 11)).map (0 :: ·)

/-- Top cover: hull edges of the whole set, the hull vertex 0, and no hull shape. -/
def topCover : List (List Int) := triBase ++ tri33.edgeCl [] ++ tri33.startCl ++ hullShapes.map tri33.notLayer

/-- The layers of the points outside the used orbits. -/
def layersOf (U : List Nat) : List (List Nat) := ((combos 1 0 11) ++ (combos 2 0 11)).filter fun L => L.all fun x => !(U.contains x)

/-- The units of a list of layers, outermost first (`U`: orbits used so far). -/
def unitsOf : List Nat → List (List Nat) → List (List Int)
  | _, [] => []
  | U, L :: Ls => tri33.layerUnits U L ++ unitsOf (U ++ L) Ls

/-- Cover of the next layer inside the layers `Ls`. -/
def nextCover (Ls : List (List Nat)) : List (List Int) :=
  let U := Ls.flatten
  triBase ++ unitsOf [] Ls ++ tri33.edgeCl U ++ (layersOf U).map tri33.notLayer

/-- The formula of the layers `Ls`. -/
def node (Ls : List (List Nat)) : List (List Int) := triBase ++ unitsOf [] Ls

end Tri
