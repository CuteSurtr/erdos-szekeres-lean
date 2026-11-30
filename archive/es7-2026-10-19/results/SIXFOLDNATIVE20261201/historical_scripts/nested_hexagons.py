"""Check the convex octagon theorems on families of concentric regular hexagons."""
import argparse
import fcntl
import importlib.util
import json
import os
from pathlib import Path
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("archived_geometric_clauses", HERE/"Check fan and phase clauses.py")
geometry = importlib.util.module_from_spec(spec)
spec.loader.exec_module(geometry)
central = geometry.central
BASE_PROOFS = ("FanChain", "PolarAngles", "BackwardFan", "HexagonNesting", "OrbitTurns", "OrientationLiterals",
               "PhaseOrder", "NestingClauses", "BackwardRules", "ArchivedBackwardRows", "BackwardClauses",
               "SixfoldGeometryModel", "AngularRays", "AngularClauses")
PURE = ["HistoricalSixfoldAngles."+name for name in ("unequal_ring_phases", "permute_hex_sectors", "normalized_family",
        "radius_le_of_containment", "ConcentricHexagons.card_vertices")]
IMPLICATIONS = ["HistoricalSixfoldAngles.nested_octagon_of_refutation", "HistoricalSixfoldAngles.concentric_octagon_of_refutation"]
HULL_LEMMAS = ["HistoricalSixfoldAngles."+name for name in ("orbit_hull_alternatives", "two_hexagon_hulls",
               "sort_nested_hulls", "hulls_comparable_of_no_octagon")]
ORBIT_IMPLICATIONS = ["HistoricalSixfoldAngles."+name for name in ("regular_hexagons_of_refutation",
                      "many_hexagons_of_refutation", "sixty_vertices_of_no_octagon")]
ORBIT_THEOREMS = ["HistoricalSixfoldAngles."+name for name in ("regular_hexagons", "sixfold_octagon", "sixfold_maximum")]
SET_LEMMAS = ["HistoricalSixfoldAngles."+name for name in ("sixtyDegreeTurn_vertex", "sixfold_centre_absent", "decompose_sixfold_set")]
SET_IMPLICATIONS = ["HistoricalSixfoldAngles."+name for name in ("sixfold_set_bound_of_refutation", "sixty_one_points_of_refutation")]
EXTREMAL_THEOREMS = ["HistoricalSixfoldAngles."+name for name in ("sixfold_set_upper_bound", "sixty_one_forces_octagon", "greatest_sixfold_size")]

def check_geometry(folder, shared):
    earlier = json.loads((HERE/"Verified geometric clauses.json").read_bytes())
    for name, digest in earlier["source_sha256"].items():
        if central.sha(HERE/name) != digest:
            raise ValueError("The archived geometric proof source changed: "+name)
    lean, math = central.environment(central.CHECKOUT, folder)
    _, env = central.environment(central.PROJECT, folder)
    env = geometry.original_modules(shared, lean, env)
    env = dict(env, LEAN_PATH=env["LEAN_PATH"]+os.pathsep+math["LEAN_PATH"])
    mapping = Path(geometry.archive.storage.settings()["original_root"])/"es8-c6-octagon-2026-11-03/encb/B_m6K8t11.cnf.map.json"
    layout = geometry.backward_rows.check(shared/"B.cnf", mapping, folder)
    angles = geometry.angular_rows.check(shared/"B.cnf", mapping, folder)
    # The recorded JSON represents the numeric chain-depth keys as strings.
    if (json.loads(json.dumps(layout)) != earlier["independently_decoded_B_rows"] or angles != earlier["angular_witnesses"]
            or layout["original_rows"] != 2387083):
        raise ValueError("The freshly decoded original formula differs")
    for name in BASE_PROOFS:
        path = folder/(name+".lean")
        shutil.copyfile(HERE/path.name, path)
        central.engine.run_lean(lean, env, central.PROJECT, folder, path)
    audited = geometry.check_module("HexagonNormalization", PURE+IMPLICATIONS, folder, central.PROJECT, lean, env, central.EVAL)
    for name in PURE:
        if set(audited[name])-central.STANDARD:
            raise ValueError("A geometric normalization lemma has unexpected dependencies: "+name)
    report = dict(geometric_model_sha256=central.sha(HERE/"Verified geometric clauses.json"),
                  original_B_sha256=geometry.reflection.phase.BASE["B"], clauses=layout["original_rows"],
                  hexagons=11, vertices_per_hexagon=6, distinct_vertices=66, octagon_vertices=8,
                  arbitrary_real_phases=True, radial_order_from_hull_containment=True,
                  independently_imported=audited, source_sha256=central.sha(HERE/"HexagonNormalization.lean"))
    central.save(HERE/"Verified hexagon normalization.json", report)
    print("Imported the geometric implication for the 66 vertices with arbitrary phases and nested hulls.",flush=True)
    return lean, env

def check_orbits(folder, lean, env):
    audited = geometry.check_module("HexagonOrbitHulls", HULL_LEMMAS+ORBIT_IMPLICATIONS,
                                    folder, central.PROJECT, lean, env, central.EVAL)
    for name in HULL_LEMMAS:
        if set(audited[name])-central.STANDARD:
            raise ValueError("A convex hull lemma has unexpected dependencies: "+name)
    central.save(HERE/"Verified sixfold orbit hulls.json", dict(
        independently_imported=audited, normalization_sha256=central.sha(HERE/"Verified hexagon normalization.json"),
        source_sha256=central.sha(HERE/"HexagonOrbitHulls.lean"), original_B_sha256=geometry.reflection.phase.BASE["B"],
        vertices_in_two_incomparable_hulls=12, sufficient_hexagons=11, sufficient_vertices=66,
        maximum_hexagons_under_avoidance=10, maximum_vertices_under_avoidance=60))
    print("Imported the hull alternative and the octagon implications for arbitrary concentric regular hexagons.",flush=True)

def check_rotation_sets(folder, lean, env, sysroot):
    audited = geometry.check_module("SixfoldRotationSets", SET_LEMMAS+SET_IMPLICATIONS,
                                    folder, central.PROJECT, lean, env, central.EVAL)
    if any(set(audited[name])-central.STANDARD for name in SET_LEMMAS):
        raise ValueError("A rotation or orbit decomposition lemma has unexpected dependencies")
    points = HERE.parents[2]/"Polygon proofs/Sixfold sixty-point configurations"
    spec = importlib.util.spec_from_file_location("historical_sixty_points", points/"Check sixfold sets.py")
    witness = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(witness)
    history = json.loads((points/"Lean cases/Sixfold00.json").read_bytes())
    originals = json.loads((points/"Historical sixfold sets.json").read_bytes())
    point_record, = (r for r in originals if r["case"]=="Sixfold00")
    if point_record["sha256"]!=history["original_sha256"] or not history["independent_import"]:
        raise ValueError("The historical coordinate receipt differs")
    lower = folder/"sixty-point-witness"
    lower.mkdir()
    builder, compiler, lower_env = witness.sizes.build_tools(lower,central.CHECKOUT,sysroot)
    if central.sha(lean)!=central.sha(compiler):
        raise ValueError("The coordinate witness and geometric result use different compilers")
    generic = lower/"SixfoldCoordinates.lean"
    shutil.copyfile(points/generic.name,generic)
    witness.geometry.compile_module(generic,lean,lower_env,central.CHECKOUT)
    source, indices = witness.prepare(point_record,lower,builder)
    if central.sha(source)!=history["source_sha256"] or indices!=history["witness_indices_in_chart_order"]:
        raise ValueError("The proof generated from the historical point list differs")
    witness.geometry.compile_module(source,lean,lower_env,central.CHECKOUT)
    lower_audit = witness.geometry.audit_module(lower,source.stem,list(history["axioms"]),lean,lower_env,central.CHECKOUT)
    if lower_audit!=history["axioms"]:
        raise ValueError("The independent coordinate import differs")
    env = dict(env,LEAN_PATH=str(lower)+os.pathsep+env["LEAN_PATH"])
    extrema = ["HistoricalSixfoldAngles."+name for name in ("archived_rotation", "witness_attains_sixty", "greatest_sixfold_size_of_refutation")]
    sharpness = geometry.check_module("SixfoldExtremal",extrema,folder,central.PROJECT,lean,env,central.EVAL)
    if set(sharpness[extrema[0]])-central.STANDARD:
        raise ValueError("The two sixty-degree rotations have unexpected axiom dependencies")
    central.save(HERE/"Verified rotational set geometry.json",dict(
        independently_imported={**audited,**sharpness},orbit_hulls_sha256=central.sha(HERE/"Verified sixfold orbit hulls.json"),
        source_sha256={name:central.sha(HERE/name) for name in ("SixfoldRotationSets.lean","SixfoldExtremal.lean")},
        original_B_sha256=geometry.reflection.phase.BASE["B"], maximum_under_avoidance=60, sufficient_points=61,
        coordinate_file=point_record["file"], coordinate_sha256=point_record["sha256"], witness_import=lower_audit))
    print("Imported rotation-set decomposition, the upper-bound implication, and the original 60-point witness together.",flush=True)
    return env

def check_conclusion(root, folder, lean, geometric_env, all_orbits, rotation_sets):
    proof = HERE.parent/"Complete finite refutations"
    spec = importlib.util.spec_from_file_location("archived_hexagon_refutations", proof/"Check complete sixfold formulas.py")
    six = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(six)
    root.mkdir(parents=True,exist_ok=True)
    with (root/".assembly.lock").open("a+") as guard:
        fcntl.flock(guard,fcntl.LOCK_EX)
        compiler, library, bases, cfg, history = six.environment.read_or_prepare(root/"shared")
        if central.sha(compiler) != central.sha(lean):
            raise ValueError("Geometry and finite proofs use different compilers")
        library = six.check_composition(root, lean, library)
        rows = {r["cnf_sha256"]:r for r in six.archive.candidates() if r["cnf"].startswith(six.phase.COLLECTION)}
        modules = [six.verify_leaf(tag,cube,root,lean,library,bases,cfg,history,rows,False)
                   for tag in "AB" for cube in six.identifiers(tag,history[tag])]
        if len(set(modules)) != 24:
            raise ValueError("The full pair of phase covers must contain exactly 24 positive cases")
        six.close_all(root,lean,library,history)
        env = six.environment.path_environment(library,[folder, root/"conclusions", *(root/m for m in modules)])
        env = dict(env,LEAN_PATH=env["LEAN_PATH"]+os.pathsep+geometric_env["LEAN_PATH"])
        audit = geometry.check_module("ArchivedConcentricOctagon",["HistoricalSixfoldAngles.concentric_octagon"],
                                      folder,central.PROJECT,lean,env,central.EVAL)
        central.save(HERE/"Verified concentric octagon.json", dict(independently_imported=audit, cases=len(modules),
            finite_refutations_sha256=central.sha(proof/"Complete finite refutations.json"),
            normalization_sha256=central.sha(HERE/"Verified hexagon normalization.json"),
            original_B_sha256=geometry.reflection.phase.BASE["B"], source_sha256=central.sha(HERE/"ArchivedConcentricOctagon.lean")))
        print("Independently imported the convex octagon theorem on the 66 vertices using all 24 original cases.",flush=True)
        if all_orbits:
            audit = geometry.check_module("ArchivedSixfoldOctagon", ORBIT_THEOREMS, folder, central.PROJECT, lean, env, central.EVAL)
            central.save(HERE/"Verified sixfold octagon.json", dict(
                independently_imported=audit, cases=len(modules), original_B_sha256=geometry.reflection.phase.BASE["B"],
                orbit_hulls_sha256=central.sha(HERE/"Verified sixfold orbit hulls.json"),
                finite_refutations_sha256=central.sha(proof/"Complete finite refutations.json"),
                source_sha256=central.sha(HERE/"ArchivedSixfoldOctagon.lean")))
            print("Imported the octagon theorem and the 60-vertex upper bound together with all original finite cases.",flush=True)
        if rotation_sets:
            audit = geometry.check_module("ArchivedSixfoldExtremal", EXTREMAL_THEOREMS, folder, central.PROJECT, lean, env, central.EVAL)
            central.save(HERE/"Verified sharp sixfold bound.json",dict(
                independently_imported=audit, cases=len(modules), original_B_sha256=geometry.reflection.phase.BASE["B"],
                rotation_sets_sha256=central.sha(HERE/"Verified rotational set geometry.json"),
                finite_refutations_sha256=central.sha(proof/"Complete finite refutations.json"),
                source_sha256=central.sha(HERE/"ArchivedSixfoldExtremal.lean")))
            print("Imported the attained maximum of 60 for rotation-invariant general-position sets avoiding convex octagons.",flush=True)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work",type=Path,required=True,help="Directory for a clean geometric build")
    parser.add_argument("--shared",type=Path,help="Common original A and B formulas and their checked modules")
    parser.add_argument("--refutation-work",type=Path,help="Also verify the actual finite cases and unconditional octagon theorem")
    parser.add_argument("--all-orbits",action="store_true",help="Also prove the results for hexagons with arbitrary hulls")
    parser.add_argument("--rotation-sets",action="store_true",help="Also prove the bound for rotation-invariant point sets and check its sharpness")
    parser.add_argument("--sysroot",type=Path,help="SDK for the sixty-point coordinate witness builder")
    args=parser.parse_args()
    work=args.work.resolve()
    work.mkdir(exist_ok=True,parents=True)
    shared=args.shared.resolve() if args.shared else (args.refutation_work.resolve()/"shared" if args.refutation_work else work/"shared")
    with tempfile.TemporaryDirectory(dir=work) as generated:
        folder=Path(generated)
        lean,env=check_geometry(folder,shared)
        all_orbits = args.all_orbits or args.rotation_sets
        if all_orbits:
            check_orbits(folder,lean,env)
        if args.rotation_sets:
            env=check_rotation_sets(folder,lean,env,args.sysroot)
        if args.refutation_work:
            check_conclusion(args.refutation_work.resolve(),folder,lean,env,all_orbits,args.rotation_sets)

if __name__=="__main__":
    main()

