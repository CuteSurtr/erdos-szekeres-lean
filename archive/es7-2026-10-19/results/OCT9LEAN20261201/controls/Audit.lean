import Oct9.Main

/-- info: 'Oct9.oct9' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Oct9.oct9
/-- info: 'Oct9.clausesOf_sound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Oct9.clausesOf_sound
/-- info: 'Oct9.cellSg_sound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Oct9.cellSg_sound

/-- info: 'Oct9.oct9_order8' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Oct9.oct9_order8

#check @Oct9.oct9
#check @Oct9.oct9_order8
#print Oct9.Verdicts
#print Oct9.TextUnsat
#print Oct9.cubes
#print Oct9.cubesOf
#print Oct9.windows
#print Oct9.NotMonotone
#print EncB.Geo.PolarLabelling
#check @Oct9.clausesOf_sound
#check @Oct9.cube_false
#print Oct9.clausesOf
