"""Compiles the Lean files of this folder in order and collects the compiler output.

    python3 -B build.py --build-dir BUILD --log-dir LOGS

Environment: LEAN (lean 4.24.0), LEAN_PATH (Mathlib v4.24.0 and the compiled Erdős–Szekeres library). The sources are copied to
BUILD/OrbitNAE and compiled there. Every module must compile without errors, warnings or the word sorry; the printed axioms of
every audited theorem must be a subset of propext, Classical.choice, Quot.sound.
"""
import argparse
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import time

HERE = Path(__file__).resolve().parent
SOURCES = HERE.parent / "lean" / "OrbitNAE"
MODULES = ["Clauses", "Labels", "Rank", "Text", "Core", "Family", "Area", "Sound", "Main", "LabelForm", "Models", "Sets",
           "Orbits", "Examples", "Audit"]
STANDARD = {"propext", "Classical.choice", "Quot.sound"}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--build-dir", required=True)
    ap.add_argument("--log-dir", required=True)
    a = ap.parse_args()
    build, logs = Path(a.build_dir).resolve(), Path(a.log_dir).resolve()
    (build / "OrbitNAE").mkdir(parents=True, exist_ok=True)
    logs.mkdir(parents=True, exist_ok=True)
    for p in SOURCES.iterdir():
        shutil.copy(p, build / "OrbitNAE" / p.name)
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(build), os.environ["LEAN_PATH"]]))
    for m in MODULES:
        src = build / "OrbitNAE" / f"{m}.lean"
        text = src.read_text()
        for word in ("sorry", "admit", "native_decide", "skipKernelTC", "unsafe", "implemented_by", "extern"):
            assert not re.search(rf"\b{word}\b", text), (m, word)
        assert not re.search(r"^\s*(axiom|opaque)\b", text, re.M), m
        out = build / "OrbitNAE" / f"{m}.olean"
        t = time.time()
        r = subprocess.run([os.environ["LEAN"], "-j1", "-s", "65536", "-DElab.async=false", "-o", str(out), f"OrbitNAE/{m}.lean"],
                           cwd=build, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        (logs / f"{m}.out").write_text(r.stdout)
        bad = [l for l in r.stdout.split("\n") if re.search(r": (error|warning)", l)]
        print(f"{m}: exit {r.returncode}, {len(bad)} errors or warnings, {time.time() - t:.0f} s, "
              f"source {hashlib.sha256(src.read_bytes()).hexdigest()}", flush=True)
        if r.returncode or bad:
            raise SystemExit(r.stdout)
    audit = (logs / "Audit.out").read_text()
    rows = re.findall(r"'([^']+)' (does not depend on any axioms|depends on axioms: \[([^\]]*)\])", audit)
    for name, _, axioms in rows:
        assert set(x.strip() for x in axioms.split(",") if x.strip()) <= STANDARD, (name, axioms)
    asked = len(re.findall(r"^#print axioms ", (SOURCES / "Audit.lean").read_text(), re.M))
    assert asked == len(rows)
    print(f"axioms: {len(rows)} theorems audited, only propext, Classical.choice, Quot.sound")


if __name__ == "__main__":
    main()
