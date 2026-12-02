import MirrorGen.Theorem

/-- info: 'MirrorGen.mirror_even' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms MirrorGen.mirror_even
/-- info: 'MirrorGen.mirror_odd' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms MirrorGen.mirror_odd

#check @MirrorGen.mirror_even
#check @MirrorGen.mirror_odd
#print MirrorGen.ETV
#print MirrorGen.etvSizes
#print MirrorGen.mirrorSizes
#print Split.Cap
#print Split.Cup
#print MirrorOdd.lineRefl
