"""Stage 7. Combine the 24 leaves: the unconditional finite refutations of both base formulas and the final geometric
theorems, among them HistoricalSixfoldAngles.greatest_sixfold_size. Prints the axioms of all of them in new Lean processes."""
import shutil

import common
import cores
import formulas
import names
import shared_modules

FINITE = common.LEAN_SOURCES / "finite"
GEOMETRY = common.LEAN_SOURCES / "geometry"
R = common.RECEIPTS / "2026-11-25"
FINAL = ("ArchivedNormalizedOctagon", "ArchivedConcentricOctagon", "ArchivedSixfoldOctagon", "ArchivedSixfoldExtremal")
RECORD = {"ArchivedNormalizedOctagon": "normalized-octagon.json", "ArchivedConcentricOctagon": "concentric-octagon.json",
          "ArchivedSixfoldOctagon": "sixfold-octagon.json", "ArchivedSixfoldExtremal": "sharp-sixfold-bound.json"}


def conclusions_source(cases):
    groups = {tag: ["SixfoldLeaf" + c.replace("/", "") for c in cases if c.startswith(tag)] for tag in "AB"}
    modules = groups["A"] + groups["B"]
    name = "HistoricalSixfoldFiniteConclusions"
    source = "\n".join("import " + mod for mod in ["FiniteSixfoldAssembly", *modules])
    source += "\nopen Std.Sat ArchivedResearchCNF SixfoldEncoderReflection CompleteSixfoldSAT\nnamespace " + name + "\n"
    for tag, group in groups.items():
        source += "private def list" + tag + " : List Cl := [" + ", ".join(n + ".cube" for n in group) + "]\n"
        source += f"private theorem same{tag} : positive{tag} = list{tag} := by native_decide\n"
        source += f"private theorem covers{tag} (c : Cl) (member : c ∈ positive{tag}) : CNF.Unsat (formula HistoricalSixfoldPhase{tag}.base ++ cubeUnits c) := by\n"
        source += f"  rw [same{tag}] at member\n  simp only [list{tag}, List.mem_cons, List.not_mem_nil, or_false] at member\n"
        source += "  rcases member with " + " | ".join("h" for _ in group) + "\n"
        source += "".join("  · subst c\n    exact " + n + ".unsat\n" for n in group)
    source += """
theorem positive_A_unsat : CNF.Unsat (formula HistoricalSixfoldPhaseA.base ++ HistoricalSixfoldPhaseA.gate) :=
  forward_of_positive coversA
theorem B_unsat : CNF.Unsat (formula HistoricalSixfoldPhaseB.base) :=
  backward_of_positive coversA coversB
end HistoricalSixfoldFiniteConclusions
"""
    return source, modules


def main():
    parser = common.parser(__doc__)
    args = parser.parse_args()
    lean = common.Lean(args)
    shared_modules.paths(lean)
    lean.add(lean.work / "witness", lean.work / "geometry")
    with common.locked(lean.work / "stage7"):
        cases = cores.order()
        source, modules = conclusions_source(cases)
        if len(set(modules)) != 24:
            raise ValueError("expected 24 leaves")
        leaves = {}
        for module in modules:
            record = common.read_json(lean.work / "leaves" / module / "leaf.json")
            if not set(record["axioms"]) <= common.NATIVE:
                raise ValueError("unexpected leaf axioms")
            leaves[module] = record
            lean.add(lean.work / "leaves" / module)
        folder = lean.work / "conclusions"
        folder.mkdir(exist_ok=True)
        lean.add(folder)
        axioms, sources, logs, audit = {}, {}, lean.logs / "axioms", lean.work / "audit"
        name = "HistoricalSixfoldFiniteConclusions"
        path = folder / (name + ".lean")
        path.write_text(source)
        sources[path.name] = common.sha(path)
        lean.compile(path, path.with_suffix(".olean"))
        axioms.update(lean.audit(name, names.CONCLUSIONS, audit, common.NATIVE, logs / (name + ".txt")))
        print("imported B_unsat and positive_A_unsat", flush=True)
        name = "HistoricalSixfoldBothEncoders"
        path = folder / (name + ".lean")
        shutil.copyfile(FINITE / path.name, path)
        sources[path.name] = common.sha(path)
        lean.compile(path, path.with_suffix(".olean"))
        axioms.update(lean.audit(name, names.BOTH, audit, common.NATIVE, logs / (name + ".txt")))
        print("imported A_unsat and B_unsat for both encoders", flush=True)
        for name in FINAL:
            path = lean.work / "geometry" / (name + ".lean")
            shutil.copyfile(GEOMETRY / path.name, path)
            sources[path.name] = common.sha(path)
            lean.compile(path, path.with_suffix(".olean"))
            axioms.update(lean.audit(name, names.FINAL[name], audit, common.NATIVE, logs / (name + ".txt")))
            print("imported", ", ".join(names.FINAL[name]), flush=True)
        bridge = lean.work / "bridge"
        lean.add(bridge)
        lean.compile(common.LEAN_SOURCES / "bridge/ArchivedOrderSix.lean", bridge / "ArchivedOrderSix.olean")
        order_six = lean.audit("ArchivedOrderSix", names.ORDER_SIX, audit, common.NATIVE, logs / "ArchivedOrderSix.txt")
        print("imported", ", ".join(names.ORDER_SIX), flush=True)
        finite = common.read_json(R / "finite-refutations.json")
        both = common.read_json(R / "both-formulas.json")
        old = {**finite["independent_import"], **both["independent_import"]}
        equal = {"HistoricalSixfoldFiniteConclusions.lean": sources["HistoricalSixfoldFiniteConclusions.lean"] == finite["source_sha256"],
                 "HistoricalSixfoldBothEncoders.lean": sources["HistoricalSixfoldBothEncoders.lean"] == both["source_sha256"]}
        for name in FINAL:
            receipt = common.read_json(R / RECORD[name])
            equal[name + ".lean"] = sources[name + ".lean"] == receipt["source_sha256"]
            old.update(receipt.get("independently_imported") or receipt.get("independent_import"))
        equal["axioms"] = {n: sorted(a) for n, a in axioms.items()} == old
        common.save(lean.work / "receipts/stage7-conclusions.json", dict(
            lean=lean.version(), formulas=formulas.BASE, leaves={m: dict(case=r["case"], core_lrat_sha256=r["core_lrat_sha256"],
            leaf_source_sha256=r["leaf_source_sha256"], cube_cnf_sha256=r["cube_cnf_sha256"]) for m, r in leaves.items()},
            sources=sources, equal_to_25_november=equal, axioms=axioms, order_six_axioms=order_six))
        print("final axioms:", axioms["HistoricalSixfoldAngles.greatest_sixfold_size"], "equal to the record:", equal, flush=True)


if __name__ == "__main__":
    main()
