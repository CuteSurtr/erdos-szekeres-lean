"""Stage 8. The public sixfold theorem without its hypothesis.

Compiles the public kernel-checked modules (encoder B and its soundness, geometry; lean/public_encoder) and the bridge:
  --formula   one native evaluation: the base formula of stage 3 equals `EncB.encB 6 8 11`, clause by clause
  --theorem   after stage 7: `SixfoldPublicBridge.sixfold_es8`, the statement of the public `EncB.Geo.sixfold_es8`
              without `CubesUnsat64`, and `SixfoldPublicBridge.greatest_sixfold_size` with the public kernel-checked 60-point
              set; native only through B_unsat and the formula comparison
Without an option only the modules and the standard-axiom part of the bridge are built."""
import common
import cores
import names
import shared_modules

PUBLIC = common.LEAN_SOURCES / "public_encoder"
SETS = common.LEAN_SOURCES / "public_sets"
BRIDGE = common.LEAN_SOURCES / "bridge"
ORDER = ["EncB." + m for m in ("Gen Dimacs Coded Cover Model ModelLemmas SortLemmas SoundOlit SoundOrbit SoundChain SoundAng "
                               "SoundRules SoundWord Satisfiable Render Compose").split()] + \
        ["ES8Geo." + m for m in ("Capstone2 KeyOrder OrbitConsistency Orbit Interface Labelling ModelBasic ArcBridge "
                                 "ModelOfLabelling Main").split()]

SET_ORDER = ["LeanLB." + m for m in ("Checker Data.C4N52 Data.C6N60 Data.C2N64 Data.MirN46 Data.C3N61 Data.C5N56 Data.C7N64 Statement "
                                     "CheckerSound Bridge Geometry Check.C6N60").split()]


def stamp_ok(source, target):
    stamp = target.with_suffix(".sha256")
    return target.is_file() and stamp.is_file() and stamp.read_text().split() == [common.sha(source), common.sha(target)]


def build(lean, source, target, **options):
    if not stamp_ok(source, target):
        lean.compile(source, target, **options)
        target.with_suffix(".sha256").write_text(common.sha(source) + " " + common.sha(target) + "\n")
        print("compiled", source.stem, flush=True)


def main():
    parser = common.parser(__doc__)
    parser.add_argument("--formula", action="store_true")
    parser.add_argument("--theorem", action="store_true")
    args = parser.parse_args()
    lean = common.Lean(args)
    shared_modules.paths(lean)
    out, bridge = lean.work / "public", lean.work / "bridge"
    lean.add(out, bridge)
    logs, audit, axioms = lean.logs / "axioms", lean.work / "audit", {}
    with common.locked(lean.work / "stage8"):
        for module in ORDER:
            relative = module.replace(".", "/")
            build(lean, PUBLIC / (relative + ".lean"), out / (relative + ".olean"), root=PUBLIC, strict=False)
        axioms.update(lean.audit("ES8Geo.Main", names.PUBLIC, audit, common.STANDARD, logs / "PublicGeometry.txt"))
        build(lean, BRIDGE / "PublicEncoderBridge.lean", bridge / "PublicEncoderBridge.olean")
        axioms.update(lean.audit("PublicEncoderBridge", names.PUBLIC_BRIDGE, audit, common.STANDARD, logs / "PublicEncoderBridge.txt"))
        for module in SET_ORDER:
            relative = module.replace(".", "/")
            build(lean, SETS / (relative + ".lean"), out / (relative + ".olean"), root=SETS, strict=False)
        build(lean, BRIDGE / "PublicSixtyPoints.lean", bridge / "PublicSixtyPoints.olean")
        axioms.update(lean.audit("PublicSixtyPoints", names.PUBLIC_SETS, audit, common.STANDARD, logs / "PublicSixtyPoints.txt"))
        print("public theorems, the public 60-point set and the bridge lemmas have standard axioms only", flush=True)
        if args.formula or args.theorem:
            build(lean, BRIDGE / "PublicEncoderFormula.lean", bridge / "PublicEncoderFormula.olean")
            axioms.update(lean.audit("PublicEncoderFormula", names.PUBLIC_FORMULA, audit, common.NATIVE, logs / "PublicEncoderFormula.txt"))
            print("the base formula equals the public encoder's clause list", flush=True)
        if args.theorem:
            lean.add(lean.work / "conclusions", *(lean.work / "leaves" / ("SixfoldLeaf" + c.replace("/", "")) for c in cores.order()))
            build(lean, BRIDGE / "PublicSixfoldTheorem.lean", bridge / "PublicSixfoldTheorem.olean")
            axioms.update(lean.audit("PublicSixfoldTheorem", names.PUBLIC_THEOREM, audit, common.NATIVE, logs / "PublicSixfoldTheorem.txt"))
            build(lean, BRIDGE / "PublicSixfoldMaximum.lean", bridge / "PublicSixfoldMaximum.olean")
            axioms.update(lean.audit("PublicSixfoldMaximum", names.PUBLIC_MAXIMUM, audit, common.NATIVE, logs / "PublicSixfoldMaximum.txt"))
            print("imported", ", ".join(names.PUBLIC_THEOREM + names.PUBLIC_MAXIMUM), flush=True)
        common.save(lean.work / "receipts/stage8-public-bridge.json", dict(lean=lean.version(), axioms=axioms,
                    sources={p.name: common.sha(p) for p in sorted(BRIDGE.glob("Public*.lean"))}))


if __name__ == "__main__":
    main()
