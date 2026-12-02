import Tri.Enc

/-!
# The fivefold instance: 35 points, 7 orbits, no convex heptagon
-/

namespace Tri
open EncB HT Ang

/-- 35 points, rotation `q ↦ q + 7`; the bracket `[a b]` is known for differences up to 14 (two fifths of a turn) and from 21 on. -/
def five35 : Par where
  n := 35
  t := 7
  m := 5
  K := 7
  kn := fun a b =>
    let d := (b + 35 - a) % 35
    if d = 0 then some false else if d ≤ 14 then some true else if 21 ≤ d then some false else none

/-- Size of the marking array for the codes. -/
def fiveBound : Nat := (5 * 7 + 2) * 35 * 35 * 35 * 35 + 2

/-- The whole formula: base and a hull edge at the label 0. -/
def fiveAll : List (List Int) := five35.baseCl 2 ++ five35.edgeCl [] ++ five35.startCl

end Tri
