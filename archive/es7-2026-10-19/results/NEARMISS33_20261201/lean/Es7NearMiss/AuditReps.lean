import Es7NearMiss.Reps

/-! Axiom audit of the part on the 473 representatives, enforced at build time. -/

/-- info: 'NearMiss.every_representative' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.every_representative
/-- info: 'NearMiss.every_representative_exact' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.every_representative_exact

#print axioms NearMiss.reps_ok
#print axioms NearMiss.reps_size
#print axioms NearMiss.reps_one
#print axioms NearMiss.representatives_length
#print axioms NearMiss.representatives_labels
#print axioms NearMiss.representativeNumbers_nodup
#print axioms NearMiss.every_representative
#print axioms NearMiss.every_representative_exact
#check @NearMiss.every_representative
#check @NearMiss.every_representative_exact
