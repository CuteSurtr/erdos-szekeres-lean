import NestedOrbitsPerturb
import NestedOrbitsExtra

/-! Prints the definitions, the statements and the axioms of the main theorems, and collects the
axioms of every declaration of the seven files. -/

open Lean Elab Command

namespace ErdosSzekeres.NestedOrbits

#print ErdosSzekeres.Point
#print ErdosSzekeres.ConvexPosition
#print ErdosSzekeres.HasConvexNGon
#print ErdosSzekeres.GeneralPosition
#print ErdosSzekeres.orient
#print rotAbout
#print rot
#print orbit3
#print tri
#print StrictlyNested
#print config
#print represented
#print AdmissibleCurve
#print inner
#print curve
#print spiral
#print family
#print pt

#check @no_three_pairs
#check @full_outer
#check @full_inner
#check @multiplicities
#check @card_le_represented_add_two
#check @multiplicities_of_card_eq
#check @card_le_add_two
#check @no_convex_hexagon
#check @no_convex_hexagon_of_order_three
#check @card_le_add_two_of_order_three
#check @nested_of_consecutive
#check @no_convex_ngon
#check @no_convex_heptagon_four
#check @heptagon_meets_five
#check @heptagon_on_five
#check @card_le_add_two_weak
#check @no_convex_hexagon_weak
#check @strictlyNested_iff_mem_interior
#check @strictlyNested_iff_orient
#check @orbit3_centre
#check @card_orbit3_eq_three_iff
#check @not_nested_centre
#check @centre_nested
#check @not_nested_self
#check @StrictlyNested.asymm
#check @StrictlyNested.disjoint
#check @config_card
#check @inner_orbit
#check @sharp
#check @family_nested
#check @family_greatest
#check @sharp_of_admissible
#check @curve_admissible
#check @spiral_admissible
#check @spiral_all
#check @sharp_spiral
#check @convexPosition_eventually
#check @exists_generic_near
#check @spiral_generic_near
#check @control_not_nested
#check @control_false_without_nesting
#check @control_pentagon

#print axioms no_three_pairs
#print axioms full_outer
#print axioms full_inner
#print axioms multiplicities
#print axioms card_le_represented_add_two
#print axioms multiplicities_of_card_eq
#print axioms card_le_add_two
#print axioms no_convex_hexagon
#print axioms no_convex_hexagon_of_order_three
#print axioms card_le_add_two_of_order_three
#print axioms nested_of_consecutive
#print axioms no_convex_ngon
#print axioms no_convex_heptagon_four
#print axioms heptagon_meets_five
#print axioms heptagon_on_five
#print axioms card_le_add_two_weak
#print axioms no_convex_hexagon_weak
#print axioms strictlyNested_iff_mem_interior
#print axioms strictlyNested_iff_orient
#print axioms orbit3_centre
#print axioms card_orbit3_eq_three_iff
#print axioms not_nested_centre
#print axioms centre_nested
#print axioms not_nested_self
#print axioms StrictlyNested.asymm
#print axioms StrictlyNested.disjoint
#print axioms config_card
#print axioms inner_orbit
#print axioms sharp
#print axioms family_nested
#print axioms family_greatest
#print axioms sharp_of_admissible
#print axioms curve_admissible
#print axioms spiral_admissible
#print axioms spiral_all
#print axioms sharp_spiral
#print axioms convexPosition_eventually
#print axioms exists_generic_near
#print axioms spiral_generic_near
#print axioms control_not_nested
#print axioms control_false_without_nesting
#print axioms control_pentagon

end ErdosSzekeres.NestedOrbits

run_cmd do
  let env ← getEnv
  let mods : List Name := [`NestedOrbitsCore, `NestedOrbitsBound, `NestedOrbitsWeak,
    `NestedOrbitsSharp, `NestedOrbitsSpiral, `NestedOrbitsPerturb, `NestedOrbitsExtra]
  let mut n := 0
  let mut unsafeOrPartial : Array Name := #[]
  let mut st : CollectAxioms.State := {}
  for (c, ci) in env.constants.map₁.toList do
    match env.getModuleIdxFor? c with
    | some i =>
      if mods.contains env.header.moduleNames[i.toNat]! then
        n := n + 1
        if ci.isUnsafe || ci.isPartial then unsafeOrPartial := unsafeOrPartial.push c
        st := ((CollectAxioms.collect c).run env |>.run st).2
    | none => pure ()
  logInfo m!"declarations of the seven files: {n}; unsafe or partial: {unsafeOrPartial}; all axioms used by them: {st.axioms}"
