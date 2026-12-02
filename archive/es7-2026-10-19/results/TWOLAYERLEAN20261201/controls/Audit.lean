import TwoLayer.Main

/-- info: 'TwoLayer.threshold' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms TwoLayer.threshold
/-- info: 'TwoLayer.no_polygon' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms TwoLayer.no_polygon
/-- info: 'TwoLayer.polygon' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms TwoLayer.polygon

#check @TwoLayer.threshold
#print TwoLayer.twoLayer
#print TwoLayer.v
#print TwoLayer.w
#print TwoLayer.pol
