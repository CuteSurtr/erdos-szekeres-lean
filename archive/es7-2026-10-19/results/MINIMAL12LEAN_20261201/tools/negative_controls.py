#!/usr/bin/env python3
"""Damaged inputs must be rejected by check_note_against_lean.py and by lean_data.py --check.

Usage: python3 -I negative_controls.py REPOSITORY_ROOT SCRATCH_DIRECTORY
Every control copies the four inputs (and lean_data.py) to a new directory, changes one place and runs the
programs on the copy. The undamaged copy must pass both.
"""
from pathlib import Path
import shutil
import subprocess
import sys

ROOT, SCRATCH = Path(sys.argv[1]), Path(sys.argv[2])
CHECKER = Path(__file__).resolve().with_name("check_note_against_lean.py")
NOTE = "docs/MINIMAL12_OBSTRUCTION.md"
CERT = "docs/certificates/minimal12/certificate.json"
CUT = "docs/certificates/minimal12/c3-cut.json"
GEN = "docs/certificates/minimal12/lean_data.py"
DATA = "ErdosSzekeres/Minimal12/Data.lean"

# name, file, old text, new text, which programs must reject it
CONTROLS = [
    ("note: one coordinate", NOTE, "| 2 | (32, 7) |", "| 2 | (32, 8) |", "n"),
    ("note: tau reversed on one orbit", NOTE, "(0\\;16\\;8)", "(0\\;8\\;16)", "n"),
    ("note: rho", NOTE, "(10\\;11)", "(10\\;12)", "n"),
    ("note: one GP sign", NOTE, "| 4 | (0,2,3,19) | $(+,+,-)$", "| 4 | (0,2,3,19) | $(+,-,-)$", "n"),
    ("note: one hull label", NOTE, "(2,11,18,3,10,19)", "(2,11,18,10,3,19)", "n"),
    ("note: orbit product D", NOTE, "X_{\\{0,3,12\\}}", "X_{\\{0,3,16\\}}", "n"),
    ("certificate.json: one coordinate", CERT, "          32,\n          7", "          32,\n          8", "nl"),
    ("c3-cut.json: one sign", CUT, '        6\n      ],\n      "sign": -1', '        6\n      ],\n      "sign": 1', "nl"),
    ("Data.lean: one coordinate", DATA, "#[(0, 0), (2, -17),", "#[(0, 0), (2, -16),", "nl"),
    ("Data.lean: one sign bit", DATA, "#[0, 3484, 2320,", "#[0, 3486, 2320,", "nl"),
    ("Data.lean: one interior witness", DATA, "⟨0, 1, 4, 6⟩,\n  ⟨0, 1, 4, 9⟩", "⟨0, 1, 4, 7⟩,\n  ⟨0, 1, 4, 9⟩", "nl"),
    ("Data.lean: one seed reversed", DATA, "  ⟨0, 6, 3⟩,", "  ⟨0, 3, 6⟩,", "nl"),
    ("Data.lean: one comparison sign", DATA, "(3, 27), (6, 24), (0, 36), true⟩", "(3, 27), (6, 24), (0, 36), false⟩", "nl"),
    ("Data.lean: larger and smaller exchanged", DATA, "(3, 27), (6, 24), (0, 36)", "(6, 24), (3, 27), (0, 36)", "nl"),
    ("Data.lean: one contraction vector", DATA, "#[(0, 0), (1, 0), (1, 4),", "#[(0, 0), (1, 0), (1, 5),", "nl"),
    ("Data.lean: reflection table", DATA, "  0, 2, 1, 7, 6, 8,", "  0, 1, 2, 7, 6, 8,", "nl"),
    ("Data.lean: six-set", DATA, "  3, 4, 5, 6, 7, 8]", "  2, 4, 5, 6, 7, 8]", "nl"),
    ("Data.lean: label order", DATA, "  0, 16, 8, 2,", "  0, 8, 16, 2,", "nl"),
]


def run(root):
    check = subprocess.run([sys.executable, "-I", "-B", str(CHECKER), str(root)], capture_output=True, text=True)
    data = subprocess.run([sys.executable, "-B", str(root / GEN), "--check"], capture_output=True, text=True)
    return check, data


def copy(target):
    if target.exists():
        shutil.rmtree(target)
    for name in (NOTE, CERT, CUT, GEN, DATA):
        (target / name).parent.mkdir(parents=True, exist_ok=True)
        (target / name).write_bytes((ROOT / name).read_bytes())


base = SCRATCH / "base"
copy(base)
check, data = run(base)
if check.returncode or data.returncode:
    raise SystemExit("the undamaged copy is rejected:\n" + check.stdout + check.stderr + data.stderr)
print("undamaged copy: accepted by both programs")
for number, (name, file, old, new, programs) in enumerate(CONTROLS):
    target = SCRATCH / ("control%02d" % number)
    copy(target)
    text = (target / file).read_text(encoding="utf-8")
    if text.count(old) < 1 or old == new:
        raise SystemExit("control not applicable: " + name)
    (target / file).write_text(text.replace(old, new, 1), encoding="utf-8")
    check, data = run(target)
    if check.returncode == 0 or not (check.stderr or check.stdout):
        raise SystemExit("ACCEPTED by check_note_against_lean.py: " + name)
    reason = (check.stderr.strip().splitlines() or check.stdout.strip().splitlines())[-1]
    line = "rejected: %-42s check_note: %s" % (name, reason[:90])
    if "l" in programs:
        if data.returncode == 0:
            raise SystemExit("ACCEPTED by lean_data.py: " + name)
        line += " | lean_data: " + data.stderr.strip().splitlines()[-1][:70]
    print(line)
    shutil.rmtree(target)
print("ALL %d DAMAGED INPUTS REJECTED" % len(CONTROLS))
