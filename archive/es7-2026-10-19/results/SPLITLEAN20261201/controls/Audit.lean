import Split.Theorems

/-- info: 'Split.split_theorem' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Split.split_theorem
/-- info: 'Split.split_iff_etv' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Split.split_iff_etv
/-- info: 'Split.no_split' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Split.no_split

#check @Split.split_theorem
#check @Split.no_split
#check @Split.split_iff_etv
#print Split.ZSplit
#print Split.Far.Outside
#print Split.Far.orientH
#print Split.ZCap
#print Split.ZCup
#print Split.SplitExists
#print Split.Etv757
