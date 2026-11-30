import Central14Witness
import CentralAreaObstructions

/-! The statements and definitions of the two modules as Lean reads them. -/

#print Central14Witness.chi
#print Central14Witness.points
#print Central14Witness.choose
#print Central14Witness.uniformCheck
#print Central14Witness.alternatingCheck
#print Central14Witness.acyclicCheck
#print Central14Witness.gpCheck
#print Central14Witness.centralCheck
#print Central14Witness.convexFour
#print Central14Witness.noSevenCheck
#print Central14Witness.area
#print Central14Witness.Realizes
#check @Central14Witness.triples_count
#check @Central14Witness.seven_sets_count
#check @Central14Witness.finite_checks
#check @Central14Witness.no_realization
#check @Central14Witness.no_central_realization
#check @Central14Witness.no_translated_central_realization
#check @Central14Witness.area_identity
#check @Central14Witness.area_translate
#print CentralAreaObstructions.area
#check @CentralAreaObstructions.pattern00_impossible
#check @CentralAreaObstructions.pattern01_impossible
#check @CentralAreaObstructions.pattern02_impossible
#check @CentralAreaObstructions.central14_0_impossible
#check @CentralAreaObstructions.central14_1_impossible
#check @CentralAreaObstructions.central14_2_impossible

/-- The two theorems named `central14_0` and `central14_1` have the same statement. -/
example : type_of% @CentralAreaObstructions.central14_0_impossible =
    type_of% @CentralAreaObstructions.central14_1_impossible := rfl
