import Four.RowC5
import Four.RowC7

/-- info: 'Four.no_model' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Four.no_model
/-- info: 'Four.fourfold32' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Four.fourfold32
/-- info: 'Four.fourfold_heptagon' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Four.fourfold_heptagon
/-- info: 'Four.fourfold_heptagon_order4' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Four.fourfold_heptagon_order4
/-- info: 'Four.rowC5' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Four.rowC5
/-- info: 'Four.rowC5_iso' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Four.rowC5_iso
/-- info: 'Four.rowC5_isometry' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Four.rowC5_isometry
/-- info: 'Four.rowC7' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Four.rowC7

#check @Four.no_model
#check @Four.fourfold32
#check @Four.fourfold_heptagon
#check @Four.fourfold_heptagon_order4
#check @Four.rowC5
#check @Four.rowC5_iso
#check @Four.rowC5_isometry
#check @Four.rowC7
#print EncB.Cut4.Fourfold32
#print Five.Verdicts
#print ErdosSzekeres.SymReduction.crot
