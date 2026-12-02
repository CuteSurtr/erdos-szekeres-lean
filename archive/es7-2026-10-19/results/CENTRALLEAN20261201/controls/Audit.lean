import Central.General

/-- info: 'Central.central' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Central.central
/-- info: 'Central.central_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Central.central_iff
/-- info: 'Central.sets' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Central.sets
/-- info: 'Central.four' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Central.four

#check @Central.central
#check @Central.central_iff
#check @Central.sets
#check @Central.four
#check @Central.half_turn
#print LeanLB.Invariant
#print LeanLB.rotAbout
