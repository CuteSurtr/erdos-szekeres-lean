import SizeRule.Main

/-- info: 'SizeRule.size_rule' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms SizeRule.size_rule

#check @SizeRule.size_rule
#print Nat.FermatPsp
#print Nat.ProbablePrime
#print LeanLB.Invariant
#print LeanLB.rotAbout
