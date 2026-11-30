import ErdosSzekeres

/-! Prints the statements behind RESULTS row C11 as Lean reads them, the definitions they use, and the kind of
every audited declaration. Run from the repository root: `lake env lean -j1 <this file>`. -/

open Lean Elab Command in
elab "#kinds " ids:ident* : command => do
  let env ← getEnv
  for id in ids do
    let n ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
    let kind := match env.find? n with
      | some (.thmInfo _) => "theorem"
      | some (.defnInfo _) => "definition"
      | some (.axiomInfo _) => "AXIOM"
      | some (.opaqueInfo _) => "opaque"
      | some (.ctorInfo _) => "constructor"
      | some (.inductInfo _) => "inductive"
      | some (.recInfo _) => "recursor"
      | some (.quotInfo _) => "quotient"
      | none => "missing"
    logInfo m!"{n}: {kind}"

namespace ErdosSzekeres.Minimal12

#kinds exists_minimal_nonrealizable bracket₃_eq_det cyclic_cut_impossible cyclic_reversed_cut_impossible
  nonrealizable signs_alternate uniform acyclic rank_three_exchange proper_restriction_integer_realizable
  contractions_realized convex_maximum seven_has_interior real_convex_iff deletion_geometry affine_of_vectors
  vector_nonrealizable reorientation_nonrealizable proper_minors_integral preservesClass_iff mem_symmetryGroup
  symmetryEquivS3 motion_orders class_orders turn_preserves_table reflection_reverses_table dihedral_action
  ErdosSzekeres.OmissionReplay.leaf_sound ErdosSzekeres.OmissionReplay.run_sound
  ErdosSzekeres.OmissionReplay.combine

/-! ## The summary -/
#print IsChirotope
#print IsUniform
#print circuit
#print IsAcyclic
#print SameSign
#print Realizable
#print ProperMinorsRealizable
#print Inside
#print ConvexIn
#print FreeThreefold
#print PreservesReorientationClass
#check @exists_minimal_nonrealizable

/-! ## The explicit table and its statements -/
#print Vertex
#print Triple
#print chi
#print turn
#print reflect
#print RealizesOn
#print VectorRealizes
#print bracket₃
#print InteriorWitness
#print InteriorWitness.Strict
#print InteriorWitness.InSet
#print AbstractlyConvex
#print AcyclicCircuit
#print ContractedBasis
#print IntegralMinor
#print det₂
#print PreservesClass
#print symmetryGroup
#print motion
#print motionPerm
#print PreservesPositiveSigns
#print HasCutSigns
#print seed
#check @bracket₃_eq_det
#check @signs_alternate
#check @uniform
#check @acyclic
#check @rank_three_exchange
#check @nonrealizable
#check @affine_of_vectors
#check @vector_nonrealizable
#check @reorientation_nonrealizable
#check @proper_restriction_integer_realizable
#check @contractions_realized
#check @proper_minors_integral
#check @seven_has_interior
#check @convex_maximum
#check @real_convex_iff
#check @deletion_geometry
#check @turn_preserves_table
#check @reflection_reverses_table
#check @dihedral_action
#check @preservesClass_iff
#check @mem_symmetryGroup
#check @symmetryEquivS3
#check @motion_orders
#check @class_orders
#check @cyclic_cut_impossible
#check @cyclic_reversed_cut_impossible

/-! ## The packed arithmetic checker -/
#print ErdosSzekeres.OmissionReplay.Excluded
#check @ErdosSzekeres.OmissionReplay.leaf_sound
#check @ErdosSzekeres.OmissionReplay.run_sound
#check @ErdosSzekeres.OmissionReplay.combine

end ErdosSzekeres.Minimal12
