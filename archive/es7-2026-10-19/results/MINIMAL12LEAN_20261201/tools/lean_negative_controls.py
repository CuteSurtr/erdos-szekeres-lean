#!/usr/bin/env python3
"""Damaged literals must make a Lean module of ErdosSzekeres/Minimal12 fail.

Usage: python3 -I lean_negative_controls.py REPOSITORY_ROOT SCRATCH_DIRECTORY
The library must have been built (the modules import ErdosSzekeres.Orientation and others from it). The modules
are copied under the module prefix M12Neg, one literal of Data.lean is changed, and the modules are compiled in
import order until one fails. The undamaged copy must compile completely. A failure counts only if Lean reports an
error at a place in a module (a crash does not). Optional further arguments select controls by number (1, 2, ...).
"""
from pathlib import Path
import os
import re
import shutil
import subprocess
import sys
import time

ROOT, SCRATCH = Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve()
ORDER = ["Types", "Data", "Cut", "OrderType", "Exchange", "Coverage", "Combinatorics", "Projective", "Minors",
         "Symmetry", "Group", "Geometry", "Summary"]
# name, old text, new text, module in which the failure is expected
CONTROLS = [
    ("one comparison sign", "(3, 27), (6, 24), (0, 36), true⟩", "(3, 27), (6, 24), (0, 36), false⟩", "Cut"),
    ("larger and smaller product exchanged in one row", "(3, 27), (6, 24), (0, 36)", "(6, 24), (3, 27), (0, 36)", "Cut"),
    ("one factor of one row", "(3, 27), (6, 24), (0, 36)", "(3, 28), (6, 24), (0, 36)", "Cut"),
    ("one seed reversed", "  ⟨0, 6, 3⟩,", "  ⟨0, 3, 6⟩,", "Cut"),
    ("one point of a deletion moved", "#[(0, 0), (2, -17),", "#[(0, 0), (2, 17),", "OrderType"),
    ("one sign of the table", "#[0, 3484, 2320,", "#[0, 3476, 2320,", "OrderType"),
    ("reflection table", "  0, 2, 1, 7, 6, 8,", "  0, 1, 2, 7, 6, 8,", "OrderType"),
    ("the first 60 interior witnesses removed", None, None, "Coverage"),
    ("one false interior witness", "⟨0, 1, 4, 6⟩,\n  ⟨0, 1, 4, 9⟩", "⟨3, 1, 4, 6⟩,\n  ⟨0, 1, 4, 9⟩", "Combinatorics"),
    ("a six-set that is not convex", "  3, 4, 5, 6, 7, 8]", "  0, 1, 4, 6, 9, 11]", "Combinatorics"),
    ("one contraction vector reversed", "#[(0, 0), (1, 0), (1, 4),", "#[(0, 0), (1, 0), (-1, -4),", "Combinatorics"),
]
env = dict(os.environ)
path = subprocess.run(["lake", "env", "printenv", "LEAN_PATH"], cwd=ROOT, text=True, capture_output=True, check=True).stdout.strip()
env["LEAN_NUM_THREADS"] = "1"


def compile_all(target, data):
    folder = target / "M12Neg"
    folder.mkdir(parents=True)
    env["LEAN_PATH"] = path + os.pathsep + str(target)
    for name in ORDER:
        text = (ROOT / "ErdosSzekeres/Minimal12" / (name + ".lean")).read_text(encoding="utf-8")
        if name == "Data":
            text = data
        (folder / (name + ".lean")).write_text(text.replace("import ErdosSzekeres.Minimal12.", "import M12Neg."), encoding="utf-8")
    for name in ORDER:
        run = subprocess.run(["lean", "-j1", "-s", "65536", "-R", str(target), "-o", str(folder / (name + ".olean")), str(folder / (name + ".lean"))],
                             cwd=ROOT, env=env, text=True, capture_output=True)  # ROOT selects the Lean toolchain
        if run.returncode:
            errors = [l for l in run.stdout.splitlines() if re.search(r"\.lean:\d+:\d+: error:", l)]
            if not errors:
                return name, "CRASH " + run.stderr.strip()[:200]
            return name, errors[0].replace(str(target) + "/", "")
    return None, ""


original = (ROOT / "ErdosSzekeres/Minimal12/Data.lean").read_text(encoding="utf-8")
rejected = crashed = 0
chosen = [int(x) for x in sys.argv[3:]] or list(range(len(CONTROLS) + 1))
for number, control in enumerate([None] + CONTROLS):
    if number not in chosen:
        continue
    target = SCRATCH / ("lean%02d" % number)
    if target.exists():
        shutil.rmtree(target)
    data, start = original, time.time()
    if control:
        name, old, new, expected = control
        if old is None:
            block = re.search(r"def interiorWitnesses .*? := #\[\n(.*?)\]\n", data, re.S).group(1)
            data = data.replace(block, ",\n".join(block.split(",\n")[60:]))
        else:
            if data.count(old) < 1:
                raise SystemExit("control not applicable: " + name)
            data = data.replace(old, new, 1)
        if data == original:
            raise SystemExit("control changed nothing: " + name)
    failed, message = compile_all(target, data)
    shutil.rmtree(target)
    if control is None:
        if failed:
            raise SystemExit("the undamaged copy fails in " + failed + ": " + message)
        print("undamaged copy: all %d modules compile (%.0f s)" % (len(ORDER), time.time() - start), flush=True)
    elif failed is None:
        raise SystemExit("ACCEPTED: " + name)
    elif message.startswith("CRASH"):
        crashed += 1
        print("not counted: %-47s in %-13s no object, but Lean aborted: %s" % (name, failed, message[6:100]), flush=True)
    else:
        rejected += 1
        print("rejected: %-50s in %-13s %s" % (name, failed, message[:110]), flush=True)
        if failed != expected:
            print("   (expected in %s)" % expected, flush=True)
print("%d DAMAGED TABLES REJECTED BY LEAN, NONE ACCEPTED, %d NOT COUNTED" % (rejected, crashed))
