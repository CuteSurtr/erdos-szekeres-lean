import Split.Theorems
open ErdosSzekeres Split
-- must fail: 32 points are not enough (the classical 32-point set has a split into 16 and 16 points; not proved in Lean)
example {z : Far} {S A B : Finset Point} (gp : GeneralPosition S) (h7 : ¬HasConvexNGon 7 S) (hS : 32 ≤ S.card)
    (hz : z.Outside S) (h : ZSplit z S A B) (hA : 2 ≤ A.card) (hB : 2 ≤ B.card) : B.card ≤ 6 ∨ A.card ≤ 6 := by
  rcases split_theorem gp h7 hS hz h hA hB with h1 | h1
  · exact Or.inl h1.2.1
  · exact Or.inr h1.2.1
