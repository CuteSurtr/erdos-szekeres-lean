import ChordLean.Chord
open ErdosSzekeres Real ChordLean
-- the condition on the angle is needed: a far point in the direction of the outer normal gives a clockwise triple
example : orient (pol 1 0) (pol 1 (π / 2)) (pol 10 (π / 4)) < 0 := by
  have h := orient_chord 1 10 (π / 4) (π / 4) (π / 4)
  have e1 : π / 4 - π / 4 = 0 := by ring
  have e2 : π / 4 + π / 4 = π / 2 := by ring
  rw [e1, e2] at h
  rw [h, cos_zero, cos_pi_div_four, sin_pi_div_four]
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h3 : 0 < Real.sqrt 2 := Real.sqrt_pos.2 (by norm_num)
  nlinarith
-- and the hypothesis is satisfiable: a point on the other side
example : 0 < orient (pol 1 0) (pol 1 (π / 2)) (pol 10 (π / 4 + π)) := by
  have h := chord (ρ := 1) (r := 10) (α := 0) (φ := π / 2) (β := π / 4 + π) one_pos (by norm_num) (by positivity)
    (by linarith [pi_pos]) (by
      have e : π / 4 + π - (0 + π / 2 / 2) = π := by ring
      rw [e, cos_pi]; norm_num)
  simpa using h
