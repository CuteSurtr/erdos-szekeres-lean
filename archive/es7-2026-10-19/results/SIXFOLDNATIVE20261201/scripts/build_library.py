"""Stage 1. Compile the 61 library modules, the support modules and the five geometry modules that import only the
library, and print the axioms of their theorems in new Lean processes."""
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
import re
import sys

import common
import names

LIBRARY = common.LEAN_SOURCES / "library"
SUPPORT = common.LEAN_SOURCES / "support"
GEOMETRY = common.LEAN_SOURCES / "geometry"
SUPPORT_ORDER = ["SixteenPointCertificate", "PagedFormula", "ArchivedLRATPages", "ArchivePageSelection",
                 "CyclicProofSoundness", "CyclicFrontierSoundness"]
PURE_ORDER = ["FanChain", "PolarAngles", "BackwardFan", "HexagonNesting", "OrbitTurns"]


def imports(path):
    return re.findall(r"^import\s+(\S+)", path.read_text(), re.M)


def build_library(lean, jobs):
    out = lean.work / "library"
    lean.add(out)
    order = (LIBRARY / "ORDER.txt").read_text().split()
    pending = {m: {i for i in imports(LIBRARY / (m.replace(".", "/") + ".lean")) if i in set(order)} for m in order}
    done, active = set(), {}

    def one(module):
        relative = module.replace(".", "/")
        source, target = LIBRARY / (relative + ".lean"), out / (relative + ".olean")
        if target.is_file() and (out / (relative + ".sha256")).is_file() and \
                (out / (relative + ".sha256")).read_text().split() == [common.sha(source), common.sha(target)]:
            return module
        lean.compile(source, target, root=LIBRARY, strict=False)
        (out / (relative + ".sha256")).write_text(common.sha(source) + " " + common.sha(target) + "\n")
        return module

    with ThreadPoolExecutor(jobs) as pool:
        while len(done) < len(order):
            for module in order:
                if len(active) < jobs and module not in done and module not in active.values() and pending[module] <= done:
                    active[pool.submit(one, module)] = module
            finished, _ = wait(active, return_when=FIRST_COMPLETED)
            for future in finished:
                done.add(future.result())
                del active[future]
    print(len(done), "library modules compiled", flush=True)


def build_group(lean, sources, order, out, strict=True):
    lean.add(out)
    for module in order:
        source, target, stamp = sources / (module + ".lean"), out / (module + ".olean"), out / (module + ".sha256")
        if target.is_file() and stamp.is_file() and stamp.read_text().split() == [common.sha(source), common.sha(target)]:
            continue
        lean.compile(source, target, root=sources, strict=strict)
        stamp.write_text(common.sha(source) + " " + common.sha(target) + "\n")
        print("compiled", module, flush=True)


def main():
    parser = common.parser(__doc__)
    parser.add_argument("--jobs", type=int, default=2)
    parser.add_argument("--library-only", action="store_true")
    args = parser.parse_args()
    lean = common.Lean(args)
    with common.locked(lean.work / "stage1"):
        build_library(lean, args.jobs)
        if args.library_only:
            return
        build_group(lean, SUPPORT, SUPPORT_ORDER, lean.work / "support")
        build_group(lean, GEOMETRY, PURE_ORDER, lean.work / "geometry")
        report = {}
        for module in PURE_ORDER:
            report.update(lean.audit(module, names.GEOMETRY[module], lean.work / "audit", common.STANDARD,
                                     lean.logs / "axioms" / (module + ".txt")))
        for module in SUPPORT_ORDER[1:]:
            report.update(lean.audit(module, names.SUPPORT[module], lean.work / "audit", common.STANDARD,
                                     lean.logs / "axioms" / (module + ".txt")))
        common.save(lean.work / "receipts" / "stage1-library.json",
                    dict(lean=lean.version(), library_modules=61, axioms=report,
                         sources={p.name: common.sha(p) for p in
                                  [*(GEOMETRY / (m + ".lean") for m in PURE_ORDER), *(SUPPORT / (m + ".lean") for m in SUPPORT_ORDER)]}))
        print(len([n for m in PURE_ORDER for n in names.GEOMETRY[m]]), "geometric lemmas with standard axioms only", flush=True)


if __name__ == "__main__":
    sys.exit(main())
