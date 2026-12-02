import CatalanSets.Theorem

/-- info: 'CatalanSets.catalan_rule' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms CatalanSets.catalan_rule

#check @CatalanSets.catalan_rule
#check @CatalanSets.leaves_catalan
#print LeanLB.Invariant
#print LeanLB.rotAbout
