import ThmA.RowC1

/-! Theorem A and row C1 (Mathlib's Euclidean plane): statements and axioms, pinned. -/

/-- info: 'ThmA.theoremA' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms ThmA.theoremA
/-- info: 'ThmA.theoremA_affine' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms ThmA.theoremA_affine
/-- info: 'rowC1_isometry' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms rowC1_isometry
/-- info: 'rowC1_affine' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms rowC1_affine

#check @rowC1_isometry
#check @rowC1_affine
#check @ThmA.theoremA
#check @ThmA.theoremA_affine
#print ThmA.Verdicts
#print Ang.HalfVerdicts
#print Tri.TextsOk
#print HT.TextUnsat
