import ChordLean.Chord

/-- info: 'ChordLean.chord' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms ChordLean.chord
/-- info: 'ChordLean.diameter' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms ChordLean.diameter
/-- info: 'ChordLean.chord_rule' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms ChordLean.chord_rule
/-- info: 'ChordLean.diameter_rule' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms ChordLean.diameter_rule

#check @ChordLean.chord
#check @ChordLean.diameter
#check @ChordLean.chord_rule
#check @ChordLean.diameter_rule
