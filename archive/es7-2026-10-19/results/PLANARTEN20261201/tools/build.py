"""Compile the Lean sources of this folder in dependency order and audit their axioms.

Environment: LEAN (lean 4.24.0) and LEAN_PATH (compiled Erdos-Szekeres library and Mathlib v4.24.0), for example
    export LEAN=$(cd "$ES_PROJECT" && lake env which lean)
    export LEAN_PATH=$(cd "$ES_PROJECT" && lake env printenv LEAN_PATH)
The sources are copied to --build-dir and compiled there. Raw compiler output goes to --log-dir, one file per module.
The script stops at the first module that fails, prints a warning, or uses an axiom other than
propext, Classical.choice and Quot.sound.
"""
import argparse
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
SOURCES = HERE.parent / "lean"
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
FORBIDDEN = re.compile(r"\b(native_decide|sorry|admit|axiom|ofReduceBool|trustCompiler|skipKernelTC|implemented_by|"
                       r"extern|unsafe|opaque|partial|csimp|reduceBool)\b")


def code_only(text):
    """Remove comments and the commands that mention sorry/axioms only to check for them."""
    text = re.sub(r"/-.*?-/", "", text, flags=re.S)
    text = re.sub(r"--.*", "", text)
    text = re.sub(r"^#print axioms .*$", "", text, flags=re.M)
    text = re.sub(r"^assert_no_sorry .*$", "", text, flags=re.M)
    text = re.sub(r"^import Mathlib\.Util\.AssertNoSorry$", "", text, flags=re.M)
    return text


def order(names):
    """Topological order of the modules that are files of this folder."""
    done, out = set(), []

    def visit(n):
        if n in done:
            return
        done.add(n)
        for m in re.findall(r"^import\s+(\S+)", (SOURCES / (n + ".lean")).read_text(), re.M):
            if m in names:
                visit(m)
        out.append(n)
    for n in sorted(names):
        visit(n)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--build-dir", required=True)
    ap.add_argument("--log-dir", required=True)
    ap.add_argument("--only", help="compile only this module and what it needs")
    ap.add_argument("--memory", default="9000", help="lean -M value in megabytes")
    args = ap.parse_args()
    build, logs = Path(args.build_dir), Path(args.log_dir)
    build.mkdir(parents=True, exist_ok=True)
    logs.mkdir(parents=True, exist_ok=True)
    names = {p.stem for p in SOURCES.glob("*.lean")}
    programs = {n for n in names if n.startswith("Write")}
    todo = order(names - programs)
    if args.only:
        keep, stack = set(), [args.only]
        while stack:
            n = stack.pop()
            if n in keep:
                continue
            keep.add(n)
            stack += [m for m in re.findall(r"^import\s+(\S+)", (SOURCES / (n + ".lean")).read_text(), re.M) if m in names]
        todo = [n for n in todo if n in keep]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(build.resolve()), os.environ["LEAN_PATH"]]))
    audit, start_all = [], time.time()
    for p in SOURCES.glob("*.lrat"):
        shutil.copyfile(p, build / p.name)
    for p in sorted(SOURCES.glob("*.lean")):
        hit = FORBIDDEN.search(code_only(p.read_text()))
        if hit and not (p.stem in programs and hit.group(1) == "partial"):
            raise SystemExit(f"{p.name}: forbidden word {hit.group(1)!r}")
    for n in todo:
        shutil.copyfile(SOURCES / (n + ".lean"), build / (n + ".lean"))
        start = time.time()
        # "./" because include_str needs a path with a parent directory; synchronous elaboration keeps the memory low
        r = subprocess.run([os.environ["LEAN"], "-j1", "-s", "65536", "-M", args.memory, "-DwarningAsError=true",
                            "-DElab.async=false", "--root=.", "-o", n + ".olean", "./" + n + ".lean"],
                           cwd=build, env=env, capture_output=True, text=True)
        (logs / (n + ".out")).write_text(r.stdout + r.stderr)
        if r.returncode or r.stderr.strip():
            raise SystemExit(f"{n}: compilation failed, see {n}.out")
        wanted = re.findall(r"^#print axioms (\S+)$", (SOURCES / (n + ".lean")).read_text(), re.M)
        found = {}
        for name, axioms in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", r.stdout):
            found[name] = {a.strip() for a in axioms.split(",") if a.strip()}
        for name in re.findall(r"'([^']+)' does not depend on any axioms", r.stdout):
            found[name] = set()
        if len(found) != len(set(wanted)) or not all(any(f == w or f.endswith("." + w) for f in found) for w in wanted):
            raise SystemExit(f"{n}: axioms were printed for {sorted(found)}, expected {wanted}")
        bad = {k: v - STANDARD for k, v in found.items() if not v <= STANDARD}
        if bad:
            raise SystemExit(f"{n}: non-standard axioms {bad}")
        digest = hashlib.sha256((SOURCES / (n + ".lean")).read_bytes()).hexdigest()
        audit.append((n, len(found), digest))
        print(f"{n}: {len(found)} axiom audits, standard axioms only, {time.time() - start:.1f} s", flush=True)
    print(f"{len(audit)} modules, {sum(a for _, a, _ in audit)} axiom audits, {time.time() - start_all:.0f} s")
    for n, _, d in audit:
        print(f"{d}  lean/{n}.lean")


if __name__ == "__main__":
    main()
