import MirrorValues.Main

/-- info: 'MirrorValues.values' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms MirrorValues.values

#check @MirrorValues.values
#print MirrorValues.MirrorMax
#print LeanLB.lineRefl
