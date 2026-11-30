"""Compile the generic modules of the four certificate families and print the axioms of every theorem in them.

The soundness lemmas must have standard axioms only. The module SixfoldCutControls holds five native control examples
(a genuine variable, invalid inputs, the integer elimination on small matrices)."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

import certbuild as build

ORDER = ["CheckedQuadratic", "SixfoldOrientationCuts", "SixfoldOrbitClauses", "SixfoldArchiveCuts", "SixfoldCutControls",
         "SixfoldNormalForms", "SixfoldChordCertificates", "SixfoldBrackets", "SixfoldPluecker", "SixfoldFinalPolynomial",
         "SixfoldArchivedBrackets"]
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
NATIVE = STANDARD | {"Lean.ofReduceBool", "Lean.trustCompiler"}


def theorems(path):
    text = path.read_text()
    space = re.search(r"^namespace (\S+)", text, re.M).group(1)
    return [space + "." + n for n in re.findall(r"^theorem (\S+)", text, re.M)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    build.add_arguments(parser)
    args = parser.parse_args()
    lean, deps, out = build.toolchain(args)
    root = args.work.absolute() / "generic"
    root.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, LEAN_NUM_THREADS="1", LEAN_PATH=os.pathsep.join([str(root), *deps]))
    report, raw = {}, ""
    for module in ORDER:
        source = root / (module + ".lean")
        shutil.copyfile(build.SOURCES / source.name, source)
        build.compile_module(source, lean, env, None)
        names = theorems(source)
        audit = root / ("Import" + module + ".lean")
        audit.write_text("import " + module + "\nimport Mathlib.Util.AssertNoSorry\n" +
                         "".join("assert_no_sorry " + n + "\n#print axioms " + n + "\n" for n in names))
        run = subprocess.run([lean, "-j1", "-DwarningAsError=true", audit.name], cwd=root, env=env, capture_output=True, text=True)
        if run.returncode:
            raise RuntimeError(run.stdout + run.stderr)
        raw += "== " + module + "\n" + run.stdout
        found = {n: [a.strip() for a in x.split(",")] for n, x in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]+)\]", run.stdout)}
        found.update({n: [] for n in re.findall(r"'([^']+)' does not depend on any axioms", run.stdout)})
        allowed = NATIVE if module == "SixfoldCutControls" else STANDARD
        if set(found) != set(names) or any(set(a) - allowed for a in found.values()):
            raise ValueError("unexpected axioms in " + module + ": " + str(found))
        report[module] = found
        print(module, len(names), "theorems,", "native controls" if module == "SixfoldCutControls" else "standard axioms only", flush=True)
    (out / "generic-axioms.txt").write_text(raw)
    build.save(out / "generic-lemmas.json", dict(modules=report, sources={m: build.sha(build.SOURCES / (m + ".lean")) for m in ORDER}))


if __name__ == "__main__":
    main()
