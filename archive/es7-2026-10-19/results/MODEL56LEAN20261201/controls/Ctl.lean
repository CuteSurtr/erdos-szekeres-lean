import Model56.Theorem
open Model56
-- the label 4l + s is the point s of layer l
example : (List.finRange 56).map rotLab = [1, 2, 3, 0, 5, 6, 7, 4, 9, 10, 11, 8, 13, 14, 15, 12, 17, 18, 19, 16, 21, 22, 23, 20, 25, 26, 27, 24, 29, 30, 31, 28, 33, 34, 35, 32,
  37, 38, 39, 36, 41, 42, 43, 40, 45, 46, 47, 44, 49, 50, 51, 48, 53, 54, 55, 52] := by decide +kernel
-- the rotation of the hypothesis is the rotation by 90 degrees: four times it is the identity, and it keeps the determinant
example (p : ℝ × ℝ) : (fun q : ℝ × ℝ => (-q.2, q.1))^[4] p = p := by simp
example (p q r : ℝ × ℝ) : det (-p.2, p.1) (-q.2, q.1) (-r.2, r.1) = det p q r := by
  simp only [det]; ring
-- both signs occur
example : chi 0 1 2 = 1 := by decide +kernel
example : chi 0 2 1 = -1 := by decide +kernel
