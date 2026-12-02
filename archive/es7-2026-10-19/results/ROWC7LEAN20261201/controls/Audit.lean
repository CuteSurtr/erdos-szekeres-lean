import RowC7.Main

/-- info: 'RowC7.rowC7' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms RowC7.rowC7
/-- info: 'RowC7.upper_big' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms RowC7.upper_big

#check @RowC7.rowC7
#print RowC7.rotSizes
#print RowC7.mirSizes
#print LeanLB.Invariant
#print LeanLB.rotAbout
#print LeanLB.lineRefl
#print ThmA.Verdicts
#print Ang.HalfVerdicts
#print Tri.TextsOk
#print HT.TextUnsat
