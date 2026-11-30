import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/- Exact central-area obstructions, 31 October 2026.
   These lemmas exclude the listed orientation patterns.
   They do not assert ES(7)=33 or any 34-point upper bound. -/

namespace CentralAreaObstructions

def area (a b c : ℝ × ℝ) : ℝ :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

theorem pattern00_identity (u0 u1 u2 u3 u4 u5 u6 u7 : ℝ × ℝ) :
    (1 * (area u0 u1 (-u4))) +
    (1 * (area u1 u2 u3)) +
    (1 * (area u1 u3 u6)) +
    (1 * (area u1 (-u7) (-u6))) +
    (1 * (area u2 u4 (-u4))) +
    (1 * (area u3 (-u6) (-u5))) +
    (1 * (area u5 u6 u7)) +
    -(1 * (area u0 u1 (-u7))) +
    -(1 * (area u0 u4 u7)) +
    -(1 * (area u1 u2 u4)) +
    -(1 * (area u2 u3 u5)) +
    -(1 * (area u2 u4 (-u7))) +
    -(1 * (area u2 (-u7) (-u5))) = 0 := by
  dsimp [area]
  ring

theorem pattern00_impossible (u0 u1 u2 u3 u4 u5 u6 u7 : ℝ × ℝ)
    (h0 : 0 < area u0 u1 (-u4))
    (h1 : 0 < area u1 u2 u3)
    (h2 : 0 < area u1 u3 u6)
    (h3 : 0 < area u1 (-u7) (-u6))
    (h4 : 0 < area u2 u4 (-u4))
    (h5 : 0 < area u3 (-u6) (-u5))
    (h6 : 0 < area u5 u6 u7)
    (h7 : area u0 u1 (-u7) < 0)
    (h8 : area u0 u4 u7 < 0)
    (h9 : area u1 u2 u4 < 0)
    (h10 : area u2 u3 u5 < 0)
    (h11 : area u2 u4 (-u7) < 0)
    (h12 : area u2 (-u7) (-u5) < 0)
    : False := by
  have hsum := pattern00_identity u0 u1 u2 u3 u4 u5 u6 u7
  linarith [hsum]

#print axioms pattern00_impossible

theorem pattern01_identity (u0 u1 u2 u3 u4 u5 u6 u7 : ℝ × ℝ) :
    (1 * (area u0 u7 (-u2))) +
    (1 * (area u0 (-u7) (-u4))) +
    (1 * (area u1 u6 (-u4))) +
    (1 * (area u1 (-u6) (-u5))) +
    (1 * (area u2 u3 u4)) +
    (1 * (area u2 (-u6) (-u4))) +
    -(1 * (area u0 u2 (-u6))) +
    -(1 * (area u0 u4 u6)) +
    -(1 * (area u1 u4 (-u7))) +
    -(1 * (area u1 u5 u7)) +
    -(1 * (area u2 u7 (-u3))) +
    -(1 * (area u3 (-u7) (-u5))) +
    -(1 * (area u3 (-u5) (-u4))) +
    -(1 * (area u4 (-u6) (-u5))) = 0 := by
  dsimp [area]
  ring

theorem pattern01_impossible (u0 u1 u2 u3 u4 u5 u6 u7 : ℝ × ℝ)
    (h0 : 0 < area u0 u7 (-u2))
    (h1 : 0 < area u0 (-u7) (-u4))
    (h2 : 0 < area u1 u6 (-u4))
    (h3 : 0 < area u1 (-u6) (-u5))
    (h4 : 0 < area u2 u3 u4)
    (h5 : 0 < area u2 (-u6) (-u4))
    (h6 : area u0 u2 (-u6) < 0)
    (h7 : area u0 u4 u6 < 0)
    (h8 : area u1 u4 (-u7) < 0)
    (h9 : area u1 u5 u7 < 0)
    (h10 : area u2 u7 (-u3) < 0)
    (h11 : area u3 (-u7) (-u5) < 0)
    (h12 : area u3 (-u5) (-u4) < 0)
    (h13 : area u4 (-u6) (-u5) < 0)
    : False := by
  have hsum := pattern01_identity u0 u1 u2 u3 u4 u5 u6 u7
  linarith [hsum]

#print axioms pattern01_impossible

theorem pattern02_identity (u0 u1 u2 u3 u4 u5 u6 u7 : ℝ × ℝ) :
    (1 * (area u0 u1 (-u5))) +
    (1 * (area u0 u4 u5)) +
    (1 * (area u1 u2 u7)) +
    (1 * (area u1 u6 (-u7))) +
    (1 * (area u2 u3 u5)) +
    (1 * (area u3 u4 u7)) +
    (1 * (area u4 u5 u6)) +
    -(1 * (area u0 u6 (-u1))) +
    -(1 * (area u0 (-u6) (-u4))) +
    -(1 * (area u1 (-u5) (-u2))) +
    -(1 * (area u2 u3 (-u7))) +
    -(1 * (area u3 u4 u5)) +
    -(1 * (area u3 u5 (-u5))) +
    -(1 * (area u4 u5 (-u7))) +
    -(1 * (area u5 u6 (-u7))) = 0 := by
  dsimp [area]
  ring

theorem pattern02_impossible (u0 u1 u2 u3 u4 u5 u6 u7 : ℝ × ℝ)
    (h0 : 0 < area u0 u1 (-u5))
    (h1 : 0 < area u0 u4 u5)
    (h2 : 0 < area u1 u2 u7)
    (h3 : 0 < area u1 u6 (-u7))
    (h4 : 0 < area u2 u3 u5)
    (h5 : 0 < area u3 u4 u7)
    (h6 : 0 < area u4 u5 u6)
    (h7 : area u0 u6 (-u1) < 0)
    (h8 : area u0 (-u6) (-u4) < 0)
    (h9 : area u1 (-u5) (-u2) < 0)
    (h10 : area u2 u3 (-u7) < 0)
    (h11 : area u3 u4 u5 < 0)
    (h12 : area u3 u5 (-u5) < 0)
    (h13 : area u4 u5 (-u7) < 0)
    (h14 : area u5 u6 (-u7) < 0)
    : False := by
  have hsum := pattern02_identity u0 u1 u2 u3 u4 u5 u6 u7
  linarith [hsum]

#print axioms pattern02_impossible

theorem central14_0_identity (u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ) :
    (1 * (area u0 u5 (-u1))) +
    (1 * (area u0 (-u5) (-u2))) +
    (1 * (area u1 u2 u6)) +
    (1 * (area u1 u4 (-u6))) +
    (1 * (area u2 u5 u6)) +
    (1 * (area u2 (-u4) (-u3))) +
    (1 * (area u3 u5 (-u4))) +
    -(1 * (area u0 u1 u4)) +
    -(1 * (area u0 u2 (-u4))) +
    -(1 * (area u1 u2 u3)) +
    -(1 * (area u1 u5 (-u3))) +
    -(1 * (area u4 u5 u6)) = 0 := by
  dsimp [area]
  ring

theorem central14_0_impossible (u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ)
    (h0 : 0 < area u0 u5 (-u1))
    (h1 : 0 < area u0 (-u5) (-u2))
    (h2 : 0 < area u1 u2 u6)
    (h3 : 0 < area u1 u4 (-u6))
    (h4 : 0 < area u2 u5 u6)
    (h5 : 0 < area u2 (-u4) (-u3))
    (h6 : 0 < area u3 u5 (-u4))
    (h7 : area u0 u1 u4 < 0)
    (h8 : area u0 u2 (-u4) < 0)
    (h9 : area u1 u2 u3 < 0)
    (h10 : area u1 u5 (-u3) < 0)
    (h11 : area u4 u5 u6 < 0)
    : False := by
  have hsum := central14_0_identity u0 u1 u2 u3 u4 u5 u6
  linarith [hsum]

#print axioms central14_0_impossible

theorem central14_1_identity (u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ) :
    (1 * (area u0 u5 (-u1))) +
    (1 * (area u0 (-u5) (-u2))) +
    (1 * (area u1 u2 u6)) +
    (1 * (area u1 u4 (-u6))) +
    (1 * (area u2 u5 u6)) +
    (1 * (area u2 (-u4) (-u3))) +
    (1 * (area u3 u5 (-u4))) +
    -(1 * (area u0 u1 u4)) +
    -(1 * (area u0 u2 (-u4))) +
    -(1 * (area u1 u2 u3)) +
    -(1 * (area u1 u5 (-u3))) +
    -(1 * (area u4 u5 u6)) = 0 := by
  dsimp [area]
  ring

theorem central14_1_impossible (u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ)
    (h0 : 0 < area u0 u5 (-u1))
    (h1 : 0 < area u0 (-u5) (-u2))
    (h2 : 0 < area u1 u2 u6)
    (h3 : 0 < area u1 u4 (-u6))
    (h4 : 0 < area u2 u5 u6)
    (h5 : 0 < area u2 (-u4) (-u3))
    (h6 : 0 < area u3 u5 (-u4))
    (h7 : area u0 u1 u4 < 0)
    (h8 : area u0 u2 (-u4) < 0)
    (h9 : area u1 u2 u3 < 0)
    (h10 : area u1 u5 (-u3) < 0)
    (h11 : area u4 u5 u6 < 0)
    : False := by
  have hsum := central14_1_identity u0 u1 u2 u3 u4 u5 u6
  linarith [hsum]

#print axioms central14_1_impossible

theorem central14_2_identity (u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ) :
    (1 * (area u0 u2 u3)) +
    (1 * (area u0 (-u6) (-u3))) +
    (1 * (area u1 u2 (-u6))) +
    (1 * (area u1 u3 u6)) +
    (1 * (area u3 u4 u5)) +
    -(1 * (area u0 u5 u6)) +
    -(1 * (area u0 (-u5) (-u2))) +
    -(1 * (area u1 u5 (-u2))) +
    -(1 * (area u1 (-u5) (-u3))) +
    -(1 * (area u2 u3 u4)) +
    -(1 * (area u2 (-u6) (-u4))) +
    -(1 * (area u4 u5 (-u6))) = 0 := by
  dsimp [area]
  ring

theorem central14_2_impossible (u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ)
    (h0 : 0 < area u0 u2 u3)
    (h1 : 0 < area u0 (-u6) (-u3))
    (h2 : 0 < area u1 u2 (-u6))
    (h3 : 0 < area u1 u3 u6)
    (h4 : 0 < area u3 u4 u5)
    (h5 : area u0 u5 u6 < 0)
    (h6 : area u0 (-u5) (-u2) < 0)
    (h7 : area u1 u5 (-u2) < 0)
    (h8 : area u1 (-u5) (-u3) < 0)
    (h9 : area u2 u3 u4 < 0)
    (h10 : area u2 (-u6) (-u4) < 0)
    (h11 : area u4 u5 (-u6) < 0)
    : False := by
  have hsum := central14_2_identity u0 u1 u2 u3 u4 u5 u6
  linarith [hsum]

#print axioms central14_2_impossible

end CentralAreaObstructions
