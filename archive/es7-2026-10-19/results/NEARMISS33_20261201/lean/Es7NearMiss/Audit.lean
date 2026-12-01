import Es7NearMiss.Main

/-! Axiom audit of the part on `best_001.txt` and of the general theorems, enforced at build time. -/

/-- info: 'NearMiss.check_sound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.check_sound
/-- info: 'NearMiss.exact_of_check' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.exact_of_check
/-- info: 'NearMiss.Best001.ok1' depends on axioms: [propext] -/
#guard_msgs in #print axioms NearMiss.Best001.ok1
/-- info: 'NearMiss.best001_exact' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.best001_exact
/-- info: 'NearMiss.best001_unique_heptagon' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.best001_unique_heptagon
/-- info: 'NearMiss.best001_existsUnique' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.best001_existsUnique
/-- info: 'NearMiss.best001_ncard' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.best001_ncard
/-- info: 'NearMiss.best001_no_octagon' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.best001_no_octagon
/-- info: 'NearMiss.best001_erase' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms NearMiss.best001_erase

#print axioms NearMiss.check_sound
#print axioms NearMiss.exact_of_check
#print axioms NearMiss.Best001.ok1
#print axioms NearMiss.best001_exact
#print axioms NearMiss.best001_unique_heptagon
#print axioms NearMiss.best001_existsUnique
#print axioms NearMiss.best001_ncard
#print axioms NearMiss.best001_no_octagon
#print axioms NearMiss.best001_erase
#check @NearMiss.best001_unique_heptagon
