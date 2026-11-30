#!/usr/bin/env python3
"""Damaged copies of the CENTRAL14 data must be rejected by check_central14.py and by Lean.

Usage: python3 -I central14_controls.py RECORD_DIRECTORY SCRATCH_DIRECTORY [REPOSITORY_ROOT]
With the third argument the damaged Lean modules are compiled too (the repository needs its Mathlib).
"""
from pathlib import Path
import os
import shutil
import subprocess
import sys

RECORD, SCRATCH = Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve()
CHECKER = Path(__file__).resolve().with_name("check_central14.py")
WIT, AREA = "Central14Witness.lean", "CentralAreaObstructions.lean"
CHI, CERT = "small-area-patterns/central14_0.chirotope.json", "central14-biquadratic.json"
FILES = [WIT, AREA, CHI, CERT, "small-area-patterns/central14_0.json", "small-area-patterns/manifest.json",
         "area-patterns/manifest.json"]
# first mask of the table with the bit of (0, 1, 2) removed
FIRST = "35137658206590185488805814739339793244345056444793476415488"
CONTROLS = [
    ("one sign of the Lean table", WIT, FIRST, str(int(FIRST) ^ (1 << (1 * 14 + 2))), True),
    ("one sign of the JSON table", CHI, "      0,\n      1,\n      2,\n      1", "      0,\n      1,\n      2,\n      -1", False),
    ("one weight of the certificate", CERT, '"weight": 1', '"weight": 2', False),
    ("one inequality dropped from the final sum", WIT, "(add_pos (add_pos l0 l1) l2)", "(add_pos l0 l1)", True),
    ("one product relation changed", WIT, "have g49 : b0_6_7 * b3_6_9 = b0_6_9 * b3_6_7 + b0_3_6 * b6_7_9",
     "have g49 : b0_6_9 * b3_6_7 = b0_6_7 * b3_6_9 + b0_3_6 * b6_7_9", True),
    ("one area of pattern00 changed", AREA, "    (1 * (area u0 u1 (-u4))) +", "    (1 * (area u0 u1 (-u5))) +", True),
    ("one sign hypothesis of pattern01 reversed", AREA, "    (h0 : 0 < area u0 u7 (-u2))", "    (h0 : area u0 u7 (-u2) < 0)", True),
]


def lean(target, module):
    root = Path(sys.argv[3]).resolve()
    path = subprocess.run(["lake", "env", "printenv", "LEAN_PATH"], cwd=root, text=True, capture_output=True, check=True).stdout.strip()
    env = dict(os.environ, LEAN_PATH=path, LEAN_NUM_THREADS="1")
    return subprocess.run(["lean", "-j1", str(target / module)], cwd=root, env=env, text=True, capture_output=True)


def copy(target):
    if target.exists():
        shutil.rmtree(target)
    for name in FILES:
        (target / name).parent.mkdir(parents=True, exist_ok=True)
        (target / name).write_bytes((RECORD / name).read_bytes())


base = SCRATCH / "base"
copy(base)
run = subprocess.run([sys.executable, "-I", "-B", str(CHECKER), str(base)], capture_output=True, text=True)
if run.returncode:
    raise SystemExit("the undamaged copy is rejected: " + run.stderr)
print("undamaged copy: accepted by check_central14.py")
for number, (name, file, old, new, compiled) in enumerate(CONTROLS):
    target = SCRATCH / ("control%02d" % number)
    copy(target)
    text = (target / file).read_text(encoding="utf-8")
    if text.count(old) < 1 or old == new:
        raise SystemExit("control not applicable: " + name)
    (target / file).write_text(text.replace(old, new, 1), encoding="utf-8")
    run = subprocess.run([sys.executable, "-I", "-B", str(CHECKER), str(target)], capture_output=True, text=True)
    if run.returncode == 0:
        raise SystemExit("ACCEPTED by check_central14.py: " + name)
    line = "rejected: %-44s check_central14: %s" % (name, (run.stderr.strip().splitlines() or ["?"])[-1][:80])
    if compiled and len(sys.argv) > 3:
        out = lean(target, file)
        errors = [l for l in out.stdout.splitlines() if "error" in l]
        if out.returncode == 0 or not errors:
            raise SystemExit("ACCEPTED by Lean: " + name)
        line += " | Lean: " + errors[0].replace(str(target) + "/", "")[:90]
    print(line, flush=True)
    shutil.rmtree(target)
print("ALL %d DAMAGED COPIES REJECTED" % len(CONTROLS))
