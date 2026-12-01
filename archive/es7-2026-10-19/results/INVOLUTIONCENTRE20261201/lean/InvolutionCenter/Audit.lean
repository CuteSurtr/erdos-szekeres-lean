import InvolutionCenter.Main
import InvolutionCenter.Planar
import InvolutionCenter.Examples
import InvolutionCenter.SignCount
import InvolutionCenter.Reorient
import InvolutionCenter.Group
import InvolutionCenter.Covector
import InvolutionCenter.IntegerBridge
import InvolutionCenter.PlanarInt

/-! Statements and axioms of the main results. -/

open InvolutionCenter

#print Chirotope3
#print Chirotope3.Uniform
#print Chirotope3.Simple
#print Chirotope3.IsCircuit
#print Chirotope3.IsCocircuit
#print Chirotope3.Acyclic
#print Chirotope3.Preserves
#print Chirotope3.Reverses
#print Chirotope3.Extends
#print IsFixedExtension
#print CenterProperties
#check @canonical_center_of_uniform
#check @canonical_center_of_free
#check @existsUnique_of_uniform
#check @existsUnique_of_free
#check @existsUnique_of_moves
#check @existsUnique_of_simple
#check @IsFixedExtension.sign_formula
#check @IsFixedExtension.localization
#check @IsFixedExtension.simple
#check @IsFixedExtension.circuit
#check @IsFixedExtension.dependent_iff
#check @IsFixedExtension.dependent_iff_of_uniform
#check @IsFixedExtension.line_iff
#check @IsFixedExtension.unique_up_to_sign
#check @IsFixedExtension.invariant
#check @IsFixedExtension.not_uniform
#check @existsUnique_of_even_order
#check @sign_count
#check @involution_unique
#check @existsUnique_of_group
#check @existsUnique_of_even_group
#check @IntegerForm.existsUnique_fixed_extension

#print axioms canonical_center_of_uniform
#print axioms canonical_center_of_free
#print axioms existsUnique_of_uniform
#print axioms existsUnique_of_free
#print axioms existsUnique_of_moves
#print axioms existsUnique_of_simple
#print axioms IsFixedExtension.sign_formula
#print axioms IsFixedExtension.localization
#print axioms IsFixedExtension.simple
#print axioms IsFixedExtension.circuit
#print axioms IsFixedExtension.dependent_iff
#print axioms IsFixedExtension.dependent_iff_of_uniform
#print axioms IsFixedExtension.line_iff
#print axioms IsFixedExtension.unique_up_to_sign
#print axioms IsFixedExtension.invariant
#print axioms IsFixedExtension.not_uniform
#print axioms existsUnique_of_even_order
#print axioms sign_count
#print axioms involution_unique
#print axioms existsUnique_of_group
#print axioms existsUnique_of_even_group
#print axioms orth_of_rank_two
#print axioms bal4_of_gp3
#print axioms HalfTurn.center
#print axioms HalfTurn.eq_center
#print axioms SignInvolution.localization_wellDefined
#print axioms SignInvolution.localization_unique
#print axioms HalfTurn.center_acyclic
#print axioms SignInvolution.between
#print axioms product_fixes
#print axioms SignInvolution.exists_extension
#print axioms SignInvolution.unique_up_to_sign
#print axioms SignInvolution.not_unique_without_acyclicity
#print axioms SignInvolution.fixed_unique
#print axioms even_order
#print axioms Chirotope3.acyclic_iff_nonneg_cocircuits
#print axioms IntegerForm.exists_unique_fixed_extension
#print axioms IntegerForm.isAcyclic_iff_circuit
#print axioms IntegerForm.existsUnique_fixed_extension
#print axioms planar
#print axioms planar_acyclic
#print axioms planar_simple
#print axioms planar_fixedExtension
#print axioms planar_center
#print axioms square_hypotheses
#print axioms cross_hypotheses
#print axioms identity_not_unique
#print axioms PlanarInt.planar_center
#print axioms PlanarInt.square_hypotheses
#print axioms PlanarInt.cross_hypotheses
#print axioms PlanarInt.identity_not_unique
