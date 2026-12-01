import RotInterval.Example

/-! Statements and axioms of the main theorems. -/

open ErdosSzekeres.RotationInterval

set_option format.width 300

#check @IsTwoChoice.exists_rep
#check @OrbitFamily.anti_exchange
#check @four_orbit_polygon
#check @representable_or_polygon
#check @four_orbits_of_not_representable
#check @four_orbits_of_not_byIntervals
#check @interval_theorem
#check @interval_theorem_generalPosition
#check @interval_theorem_intervals
#check @interval_theorem_halfTurn
#check @interval_theorem_threefold
#check @interval_theorem_order
#check @not_byIntervals_of_obstruction
#check @intervalRepresentable_iff_byIntervals
#check @IntervalRepresentable.containment
#check @sharpness
#check @threshold_optimal
#check @explicit_example

#print axioms IsTwoChoice.exists_rep
#print axioms OrbitFamily.anti_exchange
#print axioms four_orbit_polygon
#print axioms representable_or_polygon
#print axioms four_orbits_of_not_representable
#print axioms four_orbits_of_not_byIntervals
#print axioms interval_theorem
#print axioms interval_theorem_generalPosition
#print axioms interval_theorem_intervals
#print axioms interval_theorem_halfTurn
#print axioms interval_theorem_threefold
#print axioms interval_theorem_order
#print axioms not_byIntervals_of_obstruction
#print axioms intervalRepresentable_iff_byIntervals
#print axioms IntervalRepresentable.containment
#print axioms sharpness
#print axioms threshold_optimal
#print axioms explicit_example
