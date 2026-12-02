import Five.RowC7

/-- info: 'Five.rowC4' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Five.rowC4
/-- info: 'Tri.Geo.fivefold35' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Tri.Geo.fivefold35
/-- info: 'Five.theoremA' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Five.theoremA
/-- info: 'Five.theoremA_affine' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Five.theoremA_affine

/-- info: 'Five.rowC7' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Five.rowC7

#check @Five.rowC4
#check @Tri.Geo.fivefold35
#check @Tri.Geo.no_model
#check @Five.theoremA
#check @Five.theoremA_affine
#check @Five.rowC7
#print Tri.Geo.Fivefold35
#print Five.Verdicts
#print ErdosSzekeres.SymReduction.crot
