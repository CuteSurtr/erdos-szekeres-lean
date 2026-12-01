"""Negative controls for the Lean files: every damaged copy must be rejected, and for the intended reason.

    python3 -B lean_controls.py --build-dir BUILD --work-dir WORK
BUILD is a finished build directory of build.py. First the unchanged files are compiled again (baseline, must pass). For every
control the object files are copied, the named files are changed, the listed modules are compiled again in order, and the first
error must lie in the stated declaration. The controls of the definitions use a small module, `Small`, which states that
`dimacs (clauses 4)` is the text that gen_clauses.py writes for four orbits (kernel evaluation). Environment: LEAN, LEAN_PATH.
"""
import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gen_clauses

CL = "c3_area_balance_m11.clauses"


def rep(old, new, count=1):
    def change(s):
        if s.count(old) != count:
            raise SystemExit(f"control text found {s.count(old)} times: {old}")
        return s.replace(old, new)
    return change


SMALL = ('import OrbitNAE.Clauses\n\nnamespace OrbitNAE\n\nset_option maxRecDepth 100000\n\n'
         'theorem small_text : (dimacs (clauses 4)).data =\n    ("'
         + gen_clauses.text(4).replace("\n", "\\n") + '" : String).data := by\n  decide +kernel\n\nend OrbitNAE\n')

DEFS = ["Clauses", "Small"]
TEXT, DEF = ("Text", "text_check"), ("Small", "small_text")
CONTROLS = [
    # name, {file: change}, modules to compile, (module, declaration) of the first error, how it is rejected
    ("clause file: the sign of one literal", {CL: rep("\n2916 -2945 3170 0\n", "\n2916 2945 3170 0\n")}, ["Text"], TEXT, "kernel evaluation"),
    ("clause file: one variable", {CL: rep("\n2916 -2945 3170 0\n", "\n2916 -2945 3171 0\n")}, ["Text"], TEXT, "kernel evaluation"),
    ("clause file: two clauses exchanged",
     {CL: rep("2894 -3197 3180 0\n-2894 3197 -3180 0\n", "-2894 3197 -3180 0\n2894 -3197 3180 0\n")}, ["Text"], TEXT, "kernel evaluation"),
    ("clause file: the last clause missing", {CL: lambda s: "\n".join(s.split("\n")[:-2]) + "\n"}, ["Text"], TEXT, "kernel evaluation"),
    ("clause file: one more space", {CL: rep("2894 -3197 3180 0\n-2894", "2894 -3197 3180  0\n-2894")}, ["Text"], TEXT, "kernel evaluation"),
    ("clause file: no end of line after the last clause", {CL: lambda s: s[:-1]}, ["Text"], TEXT, "kernel evaluation"),
    ("definition of label: the rotation in the other direction",
     {"Clauses.lean": rep("(b + (3 - j) * m) % (3 * m)", "(b + j * m) % (3 * m)")}, DEFS, DEF, "kernel evaluation"),
    ("definition of phase: index j - s instead of s - j",
     {"Clauses.lean": rep("label m c ((s + (3 - j)) % 3)", "label m c ((j + (3 - s)) % 3)")}, DEFS, DEF, "kernel evaluation"),
    ("definition of phase: index s + j instead of s - j",
     {"Clauses.lean": rep("label m c ((s + (3 - j)) % 3)", "label m c ((s + j) % 3)")}, DEFS, DEF, "kernel evaluation"),
    ("definition of tBase: one variable more", {"Clauses.lean": rep("(firstCodes m).length + m + 3 * m * (3 * m - 1)",
                                                                   "(firstCodes m).length + m + 1 + 3 * m * (3 * m - 1)")}, DEFS, DEF, "kernel evaluation"),
    ("definition of clauses: the two clauses of a phase exchanged",
     {"Clauses.lean": rep("[phase m t.1 t.2.1 t.2.2 s, (phase m t.1 t.2.1 t.2.2 s).map fun l => -l]",
                          "[(phase m t.1 t.2.1 t.2.2 s).map fun l => -l, phase m t.1 t.2.1 t.2.2 s]")}, DEFS, DEF, "kernel evaluation"),
    ("definition of sort3: the parity of one case", {"Clauses.lean": rep("((x, z, y), true)", "((x, z, y), false)")}, DEFS, DEF, "kernel evaluation"),
    ("definition of isFirst: last members instead of first members",
     {"Clauses.lean": rep("Nat.ble (code (3 * m) t) (code (3 * m) (copy1 m t.1 t.2.1 t.2.2).1)",
                          "Nat.ble (code (3 * m) (copy1 m t.1 t.2.1 t.2.2).1) (code (3 * m) t)")}, DEFS, DEF, "kernel evaluation"),
    ("closed formula for the position", {"Rank.lean": rep("else (m - 1 - b) + (u + 1) + (c - a - 2 * m))", "else (m - 1 - b) + u + (c - a - 2 * m))")},
     ["Rank"], ("Rank", "row0"), "kernel evaluation"),
    ("soundness: a wrong parity in sort3 (also in the lemma that repeats the definition)",
     {"Clauses.lean": rep("((y, z, x), false)", "((y, z, x), true)"), "Labels.lean": rep("sort3 x y z = ((y, z, x), false)", "sort3 x y z = ((y, z, x), true)")},
     ["Clauses", "Labels", "Sound"], ("Sound", "orient_sort3"), "polynomial identity"),
    ("soundness: index s + j instead of s - j in the literals and in the proof",
     {"Sound.lean": lambda s: rep("(s + (3 - n)) % 3", "(s + n) % 3", 2)(rep("(s + (3 - j)) % 3", "(s + j) % 3", 3)(s)).replace(
         "rw [ZMod.natCast_mod, Nat.cast_add, Nat.cast_sub (le_of_lt hj)]\n    have key : ∀ u v : ZMod 3, u + (((3 : ℕ) : ZMod 3) - v) = u - v := by decide",
         "rw [ZMod.natCast_mod, Nat.cast_add]\n    have key : ∀ u v : ZMod 3, u + v = u - v := by decide"),
      "Clauses.lean": rep("label m c ((s + (3 - j)) % 3)", "label m c ((s + j) % 3)")},
     ["Clauses", "Labels", "Sound"], ("Sound", "phase_litTrue"), "identity modulo three"),
    ("core: the Grassmann-Pluecker relation with another sign",
     {"Core.lean": rep("orient Z X U * orient X Y V - orient X Y U * orient Z X V := by", "orient Z X U * orient X Y V + orient X Y U * orient Z X V := by")},
     ["Core"], ("Core", "grassmann_pluecker"), "polynomial identity"),
    ("example: a point moved too far", {"Examples.lean": rep("[279, 216,", "[289, 216,")}, ["Examples"], ("Examples", "ex_check"), "kernel evaluation"),
    ("example without symmetry: two points exchanged", {"Examples.lean": rep("[9, 7, 6, 1, 2, 7, 3, 8, 2]", "[7, 9, 6, 1, 2, 7, 3, 8, 2]")},
     ["Examples"], ("Examples", "needs_symmetry"), "evaluation"),
    ("area identity: determinant 2", {"Area.lean": rep("(hdet : α * δ - β * γ = 1)", "(hdet : α * δ - β * γ = 2)")}, ["Area"], ("Area", "area_balance"),
     "polynomial identity"),
]


def compile_(d, m):
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(d), os.environ["LEAN_PATH"]]))
    r = subprocess.run([os.environ["LEAN"], "-j1", "-s", "65536", "-DElab.async=false", "-o", f"OrbitNAE/{m}.olean", f"OrbitNAE/{m}.lean"],
                       cwd=d, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    return r.returncode, r.stdout


def declaration(path, line):
    """The declaration that contains the given line."""
    name = None
    for i, l in enumerate(path.read_text().split("\n"), 1):
        if i > line:
            break
        m = re.match(r"(?:noncomputable )?(?:theorem|def) (\S+)", l)
        name = m.group(1) if m else name
    return name


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--build-dir", required=True)
    ap.add_argument("--work-dir", required=True)
    a = ap.parse_args()
    build, d = Path(a.build_dir).resolve() / "OrbitNAE", Path(a.work_dir).resolve() / "ctl"

    def fresh():
        shutil.rmtree(d, ignore_errors=True)
        shutil.copytree(build, d / "OrbitNAE")
        (d / "OrbitNAE" / "Small.lean").write_text(SMALL)

    fresh()
    for m in ["Clauses", "Small", "Labels", "Rank", "Text", "Core", "Family", "Area", "Sound", "Examples"]:
        rc, out = compile_(d, m)
        if rc:
            raise SystemExit(f"baseline: {m} fails\n{out}")
    print("baseline: unchanged Clauses, Small, Labels, Rank, Text, Core, Family, Area, Sound, Examples accepted", flush=True)
    wrong = 0
    for what, changes, modules, expected, how in CONTROLS:
        fresh()
        for name, change in changes.items():
            p = d / "OrbitNAE" / name
            old = p.read_text()
            new = change(old)
            assert new != old, what
            p.write_text(new)
        verdict = "ACCEPTED"
        for m in modules:
            rc, out = compile_(d, m)
            if rc:
                e = re.search(r"OrbitNAE/(\w+)\.lean:(\d+):\d+: error", out)
                place = (e.group(1), declaration(d / "OrbitNAE" / f"{e.group(1)}.lean", int(e.group(2)))) if e else (m, out[:200])
                verdict = f"rejected in {place[0]}.{place[1]} ({how})" if place == expected else f"REJECTED ELSEWHERE: {place}"
                break
        wrong += not verdict.startswith("rejected")
        print(f"{what}: {verdict}", flush=True)
    shutil.rmtree(d, ignore_errors=True)
    print(f"{len(CONTROLS)} controls, {len(CONTROLS) - wrong} rejected in the intended declaration, {wrong} not")
    raise SystemExit(1 if wrong else 0)


if __name__ == "__main__":
    main()
