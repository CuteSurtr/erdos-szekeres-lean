import OrbitNAE.Orbits
import OrbitNAE.Area
import OrbitNAE.Examples
import OrbitNAE.Models

/-! Statements, definitions and axioms of the results. -/

open OrbitNAE

set_option pp.fieldNotation false

#print ErdosSzekeres.orient
#print ErdosSzekeres.GeneralPosition
#print OrbitNAE.Point
#print GenPos
#print ShiftInvariant
#print triples
#print rot
#print sort3
#print code
#print decode
#print copy0
#print copy1
#print copy2
#print isFirst
#print firstCodes
#print earlier
#print firstCopy
#print tBase
#print tVar
#print ccw
#print label
#print phase
#print clauses
#print litChars
#print clauseChars
#print dimacs
#print pt
#print LitTrue
#print varTriple
#print geoVal
#print Reads
#print affineMap

#check @nine_not_monochromatic
#check @both_signs
#check @three_orbit_nae
#check @order_three_both_signs
#check @order_three_nae
#check @order_three_set
#check @shiftInvariant_of_affine
#check @rot_eq_mod
#check @label_spec
#check @pt_label
#check @geoVal_reads
#check @clauses_true
#check @geoVal_clauses
#check @rank_table
#check @clause_width
#check @clause_count
#check @clause_file
#check @clauses_true_labels
#check @eleven_labels
#check @eleven_orbits
#check @eleven_orbits_geoVal
#check @orbit_equiv
#check @set_family
#check @thirty_three_points
#check @area_balance
#print LabelSymmetric
#check @phase_labels
#check @model_m9_not_realizable
#check @model_m10_not_realizable
#check @model_m10_conv_not_realizable
#check @example_family
#check @needs_symmetry

-- evaluated, not proved: the number of characters of the file
#eval clauseFile.length

#print axioms OrbitNAE.no_cycle
#print axioms OrbitNAE.nine_not_monochromatic
#print axioms OrbitNAE.both_signs
#print axioms OrbitNAE.three_orbit_nae
#print axioms OrbitNAE.order_three_both_signs
#print axioms OrbitNAE.order_three_nae
#print axioms OrbitNAE.order_three_set
#print axioms OrbitNAE.shiftInvariant_of_affine
#print axioms OrbitNAE.GenPos.injective
#print axioms OrbitNAE.firstCopy_spec
#print axioms OrbitNAE.rank_table
#print axioms OrbitNAE.tBase_eleven
#print axioms OrbitNAE.clause_file
#print axioms OrbitNAE.clause_count
#print axioms OrbitNAE.clause_width
#print axioms OrbitNAE.pt_label
#print axioms OrbitNAE.geoVal_reads
#print axioms OrbitNAE.clauses_true
#print axioms OrbitNAE.geoVal_clauses
#print axioms OrbitNAE.clauses_true_labels
#print axioms OrbitNAE.eleven_labels
#print axioms OrbitNAE.eleven_orbits
#print axioms OrbitNAE.eleven_orbits_geoVal
#print axioms OrbitNAE.phase_labels
#print axioms OrbitNAE.model_m9_not_realizable
#print axioms OrbitNAE.model_m10_not_realizable
#print axioms OrbitNAE.model_m10_conv_not_realizable
#print axioms OrbitNAE.orbit_equiv
#print axioms OrbitNAE.set_family
#print axioms OrbitNAE.thirty_three_points
#print axioms OrbitNAE.area_balance
#print axioms OrbitNAE.example_family
#print axioms OrbitNAE.needs_symmetry
