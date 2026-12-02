import ThmA.RowC2
import ThmA.RowC4
import GeoAng.HalfSym
import GeoTri.SymLink

/-! Rows C2, C3, C4 from the texts: statements and axioms, pinned. (A second file: `SymRed` and `SymAll` declare the same names.) -/

/-- info: 'rowC2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms rowC2
/-- info: 'rowC2_iso' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms rowC2_iso
/-- info: 'rowC4' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms rowC4
/-- info: 'Ang.Geo.symHalfTurn34_of_verdicts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Ang.Geo.symHalfTurn34_of_verdicts
/-- info: 'Tri.Geo.symThreefold33_of_texts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Tri.Geo.symThreefold33_of_texts
/-- info: 'Tri.Geo.fivefold35_of_text' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Tri.Geo.fivefold35_of_text

#check @rowC2
#check @rowC2_iso
#check @rowC4
#check @Ang.Geo.symHalfTurn34_of_verdicts
#check @Tri.Geo.symThreefold33_of_texts
#check @Tri.Geo.fivefold35_of_text
