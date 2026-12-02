import SymSets.Small

/-- info: 'SymSets.fortyNine' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms SymSets.fortyNine
/-- info: 'SymSets.primeFoldSets' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms SymSets.primeFoldSets

#check @SymSets.fortyNine
#check @SymSets.primeFoldSets
#print SymSets.SameOrderType
#print LeanLB.Invariant
#print LeanLB.rotAbout
