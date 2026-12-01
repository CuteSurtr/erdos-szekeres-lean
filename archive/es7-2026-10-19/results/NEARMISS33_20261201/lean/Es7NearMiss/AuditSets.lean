import Es7NearMiss.AllSets

/-! Axiom audit of the part on all 5,196 saved sets, enforced at build time. -/

/-- info: 'NearMiss.every_saved' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.every_saved
/-- info: 'NearMiss.every_one_number' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.every_one_number
/-- info: 'NearMiss.every_two_number' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.every_two_number

#print axioms NearMiss.sets_ok
#print axioms NearMiss.sets_size
#print axioms NearMiss.saved_labels
#print axioms NearMiss.ones_length
#print axioms NearMiss.twos_length
#print axioms NearMiss.every_saved
#print axioms NearMiss.every_one_number
#print axioms NearMiss.every_two_number
#check @NearMiss.every_saved
#check @NearMiss.every_one_number
#check @NearMiss.every_two_number
