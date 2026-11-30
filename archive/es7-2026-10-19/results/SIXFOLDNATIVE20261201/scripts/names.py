"""Names of the theorems whose axioms are printed, by module."""
E = "ErdosSzekeres.SixfoldEncoding."
A = "HistoricalSixfoldAngles."


def _n(prefix, words):
    return [prefix + w for w in words.split()]


SUPPORT = {
    "PagedFormula": ["ArchivedResearchCNF.selected_mem", "ArchivedResearchCNF.unsat_of_checked_blocks"],
    "ArchivedLRATPages": ["ArchivedLRATPages.consume_spec", "ArchivedLRATPages.run_spec", "ArchivedLRATPages.check_sound"],
    "ArchivePageSelection": ["ArchivedResearchCNF.unsat_of_member_subset", "ArchivedResearchCNF.unsat_of_direct_pages",
                             "ArchivedResearchCNF.unsat_of_selected_pages"],
    "CyclicProofSoundness": ["Erdos810.CyclicArchive.all_exact_formulas_unsat"],
    "CyclicFrontierSoundness": ["Erdos810.CyclicFrontier.covers", "Erdos810.CyclicFrontier.eliminate_closed"],
}

FINITE_GENERIC = {
    "HistoricalSixfoldCubes": _n("HistoricalSixfoldCubes.", "selected_true covered rejected"),
    "SixfoldEncoderReflection": _n("SixfoldEncoderReflection.", "model_reflection transfer_refutation"),
}
PHASE = {tag: _n("HistoricalSixfoldPhase" + tag + ".", "counts covers covers_by_phase_orders impossible_cases") for tag in "AB"}
REFLECTION = _n("HistoricalSixfoldReflection.", "models cube_count phase_refutations")
COMPOSITION = _n("CompleteSixfoldSAT.", "counts b_cases forward_of_positive backward_of_positive")
INVERSE = _n("HistoricalSixfoldInverseModels.", "model_of_A A_unsat_of_B unsat_iff invalid_reference_rejected")
CONCLUSIONS = _n("HistoricalSixfoldFiniteConclusions.", "positive_A_unsat B_unsat")
BOTH = _n("HistoricalSixfoldBothEncoders.", "A_unsat B_unsat")

# The 98 theorems of the geometry folder. The order inside a module is the order of the 25 November receipts.
GEOMETRY = {
    "FanChain": _n(E, "polygon_of_fan polygon_of_rotated_fan reach_start reach_extend octagon_of_reach_seven "
                      "terminal_clause tangent_support terminal_clause_in_disk"),
    "PolarAngles": _n(E, "polar_radius orient_polar sin_split_strict polar_outer_middle polar_surrounding "
                         "terminal_clause_for_rings"),
    "BackwardFan": _n(E, "backward_start backward_extend forward_of_backward_seven backward_terminal_for_rings"),
    "HexagonNesting": _n(E, "polar_same_circle hex_edge_nonnegative nested_hexagon_edge"),
    "OrbitTurns": _n(E, "sector_angle_lt_iff angle_antipode angle_next_turn polar_next_turn next_hex_vertex "
                        "advance_sector_val turn_rotate_sectors turn_permutations"),
    "OrientationLiterals": _n("HistoricalSixfoldOrbits.", "layout_count valid_witness signed_turn literal_truth dimacs_range "
                              "other_variables archived_literal_evaluates all_literals_in_general_position"),
    "PhaseOrder": _n("HistoricalSixfoldOrder.", "assign_pair assign_outside rows_true order_true historical_order_clauses"),
    "NestingClauses": _n("HistoricalSixfoldNesting.", "nested_edge_signs archived_B_nesting historical_order_and_nesting"),
    "BackwardRules": _n("HistoricalSixfoldBackward.", "checked_witness variable_layout"),
    "ArchivedBackwardRows": _n("HistoricalSixfoldBackward.", "archived_rule_count archived_rules"),
    "BackwardClauses": _n("HistoricalSixfoldBackward.", "auxiliary_true negative_turn_true rule_true historical_backward_clauses"),
    "SixfoldGeometryModel": _n("HistoricalSixfoldGeometry.", "label_point model_phase_clauses model_phase_pair "
                               "model_positive_turn model_nesting_clauses outside_angular_block angular_block_of_refutation"),
    "AngularRays": _n(A, "rank_lt_iff rank_eq_iff point_at_lift before_iff positive_of_circle_order"),
    "AngularClauses": _n(A, "historical_angular_clauses geometric_model convex_octagon_of_refutation"),
    "HexagonNormalization": _n(A, "unequal_ring_phases permute_hex_sectors normalized_family radius_le_of_containment "
                               "ConcentricHexagons.card_vertices nested_octagon_of_refutation concentric_octagon_of_refutation"),
    "HexagonOrbitHulls": _n(A, "orbit_hull_alternatives two_hexagon_hulls sort_nested_hulls hulls_comparable_of_no_octagon "
                            "regular_hexagons_of_refutation many_hexagons_of_refutation sixty_vertices_of_no_octagon"),
    "SixfoldRotationSets": _n(A, "sixtyDegreeTurn_vertex sixfold_centre_absent decompose_sixfold_set "
                              "sixfold_set_bound_of_refutation sixty_one_points_of_refutation"),
    "SixfoldExtremal": _n(A, "archived_rotation witness_attains_sixty greatest_sixfold_size_of_refutation"),
}
FINAL = {
    "ArchivedNormalizedOctagon": _n(A, "convex_octagon"),
    "ArchivedConcentricOctagon": _n(A, "concentric_octagon"),
    "ArchivedSixfoldOctagon": _n(A, "regular_hexagons sixfold_octagon sixfold_maximum"),
    "ArchivedSixfoldExtremal": _n(A, "sixfold_set_upper_bound sixty_one_forces_octagon greatest_sixfold_size"),
}

# The 51 geometric lemmas with standard axioms only.
STANDARD_LEMMAS = [n for m in ("FanChain", "PolarAngles", "BackwardFan", "HexagonNesting", "OrbitTurns", "AngularRays")
                   for n in GEOMETRY[m]] + \
    ["HistoricalSixfoldOrbits.other_variables", "HistoricalSixfoldBackward.checked_witness",
     "HistoricalSixfoldBackward.auxiliary_true", "HistoricalSixfoldGeometry.label_point"] + \
    GEOMETRY["HexagonNormalization"][:5] + GEOMETRY["HexagonOrbitHulls"][:4] + GEOMETRY["SixfoldRotationSets"][:3] + \
    [A + "archived_rotation"]
assert len(STANDARD_LEMMAS) == len(set(STANDARD_LEMMAS)) == 51
assert sum(map(len, GEOMETRY.values())) + sum(map(len, FINAL.values())) == 98
SIXTY = "original_set size gp upper attained no_octagon rotated origin_absent".split()
# New on 1 December 2026: the rotation in the notation of the public records.
BRIDGE = _n(A, "sixtyDegreeTurn_eq_rotAbout rotAbout_five_sixths closed_under_inverse closed_of_order_six orderSixAvoidingSizes_eq")
ORDER_SIX = _n(A, "order_six_octagon greatest_order_six_size")
# The public theorems (records ENCBLEAN and LAYERLEAN) that the second end theorem uses, and the bridge to them.
PUBLIC = _n("EncB.Geo.", "sixfold66_of_no_model sixfold66_of_unsat sixfold66_of_cubes64 sixfold_es8 sixfold_es8_order6") + \
    ["EncB.encB_satisfiable_6811", "EncB.encB_unsat_of_cubesUnsat64", "ErdosSzekeres.LayerLemma.sixfold_octagon"]
PUBLIC_BRIDGE = _n("SixfoldPublicBridge.", "decodeLit_eq not_satisfiable_of_unsat encB_unsat_of_equal")
PUBLIC_FORMULA = ["SixfoldPublicBridge.same_formula"]
PUBLIC_THEOREM = _n("SixfoldPublicBridge.", "encB_unsat sixfold66 sixfold_es8 sixfold_es8_order6")
PUBLIC_SETS = ["SixfoldPublicBridge.sixfold60"]
PUBLIC_MAXIMUM = _n("SixfoldPublicBridge.", "sixty_attained greatest_sixfold_size")
