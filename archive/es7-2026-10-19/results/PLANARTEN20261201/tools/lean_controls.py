"""Negative controls for the Lean files: each changed copy must fail to compile.

    python3 -B lean_controls.py --build-dir BUILD --work-dir WORK
BUILD is a finished build directory of build.py (its object files are used for the imports). Environment: LEAN, LEAN_PATH.
"""
import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess

HERE = Path(__file__).resolve().parent
SOURCES = HERE.parent / "lean"


def once(text, old, new):
    if text.count(old) < 1:
        raise SystemExit(f"control text not found: {old}")
    return text.replace(old, new, 1)


def mutate_lrat(text, kind):
    lines = text.split("\n")
    adds = [i for i, x in enumerate(lines) if x and " d " not in x]
    i = adds[len(adds) // 2]
    ns = lines[i].split()
    z = ns.index("0")
    if kind == "hint":          # drop the last hint (the conflict clause)
        ns = ns[:-2] + ns[-1:]
    if kind == "literal":       # drop the first literal of the derived clause
        ns = ns[:1] + ns[2:]
    lines[i] = " ".join(ns)
    return "\n".join(lines)


CONTROLS = [
    ("ten-point witness: a convex quadruple in the list", "PlanarTenWitness", lambda s: once(s, "(1,3,4,9)", "(0,1,2,4)"), None),
    ("ten-point witness: a quadruple removed", "PlanarTenWitness", lambda s: once(s, ",(0,2,5,6)]", "]"), None),
    ("ten-point witness: a wrong heptagon", "PlanarTenWitness", lambda s: once(s, "{0,1,2,4,6,7,9}", "{0,1,2,4,5,7,9}"), None),
    ("pair bound: eight points instead of nine", "PairModelBound",
     lambda s: s.replace("(large : 9 ≤ n)", "(large : 8 ≤ n)"), None),
    ("omission certificate: a cut with another third label", "OmissionFacts", lambda s: once(s, ".cut 0 1 ", ".cut 2 3 "), None),
    ("omission certificate: a child removed", "OmissionFacts", lambda s: re.sub(r"\.cut \d+ \d+ \d+, ", "", s, count=1), None),
    ("omission certificate: a wrong relabelling", "OmissionFacts", lambda s: once(s, "[0,1,2,3,4,5,", "[1,0,2,3,4,5,6,"), None),
    ("replay: a hint removed", "SmallReplay7", lambda s: s, lambda t: mutate_lrat(t, "hint")),
    ("replay: a literal removed", "SmallReplay7", lambda s: s, lambda t: mutate_lrat(t, "literal")),
    ("replay: the refutation of seven points for eight points", "SmallReplay7",
     lambda s: s.replace("constraints 7", "constraints 8").replace("``constraints) (mkNatLit 7)", "``constraints) (mkNatLit 8)")
     .replace("``numbered) (mkNatLit 7)", "``numbered) (mkNatLit 8)"), None),
    ("anchor: a heptagon removed", "OctagonAnchor", lambda s: re.sub(r"(def gon7 : List \(List ℕ\) := \[\n  )\[[\d,]*\],", r"\1", s), None),
    ("anchor: a repair removed", "OctagonAnchor", lambda s: re.sub(r"(def repairLists : List \(List ℕ\) := \[\n  )\[[\d,]*\],", r"\1", s), None),
    ("anchor: a point moved (another order type)", "OctagonAnchor", lambda s: once(s, "![57,17]", "![57,27]"), None),
    # the reader is not trusted: here it does not check anything, and the kernel has to reject the step
    ("replay: a literal removed, and a reader without checks", "SmallReplay7", lambda s: s, lambda t: mutate_lrat(t, "literal"),
     ("KernelReplay", lambda s: once(once(s, 'if r != 2^u then return .error "hint is not a unit"', "pure ()"),
                                     'else return .error "no conflict"', "else return .ok out.toList"))),
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--build-dir", required=True)
    ap.add_argument("--work-dir", required=True)
    args = ap.parse_args()
    work = Path(args.work_dir)
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(Path(args.build_dir).resolve()), os.environ["LEAN_PATH"]]))
    failures = 0
    for i, (what, module, change, lrat, *more) in enumerate(CONTROLS):
        d = work / f"control{i}"
        d.mkdir(parents=True, exist_ok=True)
        source = (SOURCES / (module + ".lean")).read_text()
        changed = change(source)
        for p in SOURCES.glob("*.lrat"):
            text = p.read_text()
            if lrat and p.stem == "small7":
                new = lrat(text)
                assert new != text
                text = new
            (d / p.name).write_text(text)
        if not lrat and changed == source:
            raise SystemExit(f"{what}: nothing was changed")
        (d / (module + ".lean")).write_text(changed)
        command = [os.environ["LEAN"], "-j1", "-s", "65536", "-M", "9000", "-DElab.async=false", "--root=."]
        here = dict(env, LEAN_PATH=os.pathsep.join([str(d.resolve()), env["LEAN_PATH"]]))
        for other, edit in more:
            (d / (other + ".lean")).write_text(edit((SOURCES / (other + ".lean")).read_text()))
            subprocess.run(command + ["-o", other + ".olean", "./" + other + ".lean"], cwd=d, env=here, check=True,
                           capture_output=True)
        r = subprocess.run(command + ["./" + module + ".lean"], cwd=d, env=here, capture_output=True, text=True)
        first = next((x for x in (r.stdout + r.stderr).split("\n") if "error" in x), "")
        ok = r.returncode != 0 and "error" in first
        failures += not ok
        print(("rejected  " if ok else "ACCEPTED  ") + f"{what}: {first[:150]}", flush=True)
        shutil.rmtree(d)
    print("all controls rejected" if not failures else f"{failures} CONTROLS ACCEPTED")
    raise SystemExit(failures != 0)


if __name__ == "__main__":
    main()
