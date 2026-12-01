import Es7NearMiss.Classes

/-! Axiom audit of the part on order types, enforced at build time. -/

/-- info: 'NearMiss.keyM_eq_of_sameOrderType' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.keyM_eq_of_sameOrderType
/-- info: 'NearMiss.member_sound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.member_sound
/-- info: 'NearMiss.representatives_pairwise' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.representatives_pairwise
/-- info: 'NearMiss.every_one' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.every_one
/-- info: 'NearMiss.classification' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.classification

#print axioms NearMiss.keyM_eq_of_sameOrderType
#print axioms NearMiss.member_sound
#print axioms NearMiss.representatives_pairwise
#print axioms NearMiss.every_one
#print axioms NearMiss.classification
#check @NearMiss.representatives_pairwise
#check @NearMiss.classification
