"""Stage 2. Make the two base formulas with the public encoders and check every recorded hash.

    python3 -B formulas.py --out FORMULAS              run both encoders (about 15 s, stdlib only)
    python3 -B formulas.py --out FORMULAS --check      only check the hashes of existing files

The folder then holds A.cnf (542c8a3a...), B.cnf (479e31a9...), the encoder metadata and the variable map of
encoder B. The 96 cube formulas are the base with 6 more unit clauses; `cube_hash` recomputes their SHA-256 from the
base and compares them with the public ledgers (inputs/ledgers)."""
import argparse
import csv
import hashlib
from itertools import product
import json
from pathlib import Path
import subprocess
import sys

import common

VARIABLES, CLAUSES = 78059, 2387083
BASE = {"A": "542c8a3a2c4484a7d60b5fdb8efc0f3506d782031fc4b4625604b360211ad51e",
        "B": "479e31a9e8d58d752c86b9abf02fb799c10615a7e61a88f132c49734674f37fc"}
META = {"A": "f8bf1cd8b0b1e8ab61ed4ed26439254ef40fdbb0850902f004b5db97ef2f9791",
        "B": "f7f56d2108524d3c3d67dabfbeff6f6085fb426b55bf5aa51263d032a01fbce6"}
MAP_B = "d95551b674977b70f0f52f98c4844984e43d6f0c87c18dac1ccfbdc145a795a2"
ENCODERS = {"encoder_a_gen.py": "4564e7f0ff1d3794917414002b4847cca6f0753420bd806af9d107f2a361bace",
            "encoder_b_gen_b2.py": "3d47459a9723b5f7344205f3f2d7463e0be00b41c5070155e5da8dbf78fd40ba"}
LEDGERS = {"replay-2026-11-06.results.tsv": "b8d4f6e61db28b909f6c1756fa70eb91f0c504328ba947378b9ee3e492cd92fa",
           "noty12-2026-11-06.results.tsv": "19c8065a55a0fef5fddd4e56a4da81fe6aee1bbcf97493d86950ad30100759db",
           "noty12-2026-11-06.cubes.sha256": "51c9ba32d4020be0bb547049e3ca94263ba48a6a726333f47edeb11f8d8b8f1f"}


def dimacs(clause):
    return (" ".join(map(str, clause)) + " 0\n").encode()


def history():
    """The 96 recorded cube formulas: 64 positive ones and the 32 negative ones of encoder B."""
    folder = common.INPUTS / "ledgers"
    for name, pin in LEDGERS.items():
        if common.sha(folder / name) != pin:
            raise ValueError("changed ledger " + name)
    rows = {}
    for kind, name in [("positive", "replay-2026-11-06.results.tsv"), ("negative", "noty12-2026-11-06.results.tsv")]:
        with (folder / name).open() as stream:
            for r in csv.DictReader(stream, delimiter="\t"):
                if r["cadical_rc"] != "20" or r["verdict"] != "ACCEPTED" or r["cake_line"] != "s VERIFIED UNSAT":
                    raise ValueError("unexpected recorded verdict")
                key = (r.get("enc", "B"), r["cube"])
                if key in rows or r["cube"][0] != ("n" if kind == "negative" else "c"):
                    raise ValueError("duplicate or malformed cube")
                rows[key] = r
    listed = {Path(path).stem: h for h, path in
              (line.split() for line in (folder / "noty12-2026-11-06.cubes.sha256").read_text().splitlines())}
    if len(rows) != 96 or listed != {n: r["cnf_sha256"] for (tag, n), r in rows.items() if n.startswith("n")}:
        raise ValueError("incomplete sign partition in the ledgers")
    return rows


def phase_variables(tag):
    """DIMACS variables of Y(1,2), Y(1,3), Y(1,4), Y(2,3), Y(2,4), Y(3,4)."""
    path = common.INPUTS / "metadata" / (tag + "6.meta.json")
    if common.sha(path) != META[tag]:
        raise ValueError("encoder metadata differs")
    table = common.read_json(path)["Y"]
    return [table[f"{i},{j}"] for i in range(1, 5) for j in range(i + 1, 5)]


def cube_literals(tag, cube):
    sign = {"c": "1", "n": "0"}[cube[0]]
    return [v if bit == "1" else -v for v, bit in zip(phase_variables(tag), sign + cube[1:], strict=True)]


def cube_hashes(base, literal_lists):
    """SHA-256 of `base` with the header count raised by 6 and the six units appended, for several cubes."""
    with open(base, "rb") as stream:
        if stream.readline() != b"p cnf %d %d\n" % (VARIABLES, CLAUSES):
            raise ValueError("unexpected DIMACS header")
        prefix = hashlib.sha256(b"p cnf %d %d\n" % (VARIABLES, CLAUSES + 6))
        for block in iter(lambda: stream.read(4 << 20), b""):
            prefix.update(block)
    result = []
    for literals in literal_lists:
        h = prefix.copy()
        h.update(b"".join(dimacs([v]) for v in literals))
        result.append(h.hexdigest())
    return result


def write_cube(base, literals, target):
    with open(base, "rb") as source, open(target, "wb") as out:
        if source.readline() != b"p cnf %d %d\n" % (VARIABLES, CLAUSES):
            raise ValueError("unexpected DIMACS header")
        out.write(b"p cnf %d %d\n" % (VARIABLES, CLAUSES + 6))
        for block in iter(lambda: source.read(4 << 20), b""):
            out.write(block)
        out.write(b"".join(dimacs([v]) for v in literals))


def check(folder):
    folder = Path(folder)
    for tag in "AB":
        if common.sha(folder / (tag + ".cnf")) != BASE[tag]:
            raise ValueError("base formula differs: " + tag)
    if common.sha(folder / "B.cnf.map.json") != MAP_B:
        raise ValueError("variable map of encoder B differs")
    rows = history()
    for tag in "AB":
        cubes = [c for t, c in rows if t == tag]
        for cube, value in zip(cubes, cube_hashes(folder / (tag + ".cnf"), [cube_literals(tag, c) for c in cubes]), strict=True):
            if value != rows[tag, cube]["cnf_sha256"]:
                raise ValueError("cube formula differs: " + tag + "/" + cube)
    return len(rows)


def generate(folder):
    folder = Path(folder).absolute()
    folder.mkdir(parents=True, exist_ok=True)
    for name, pin in ENCODERS.items():
        if common.sha(common.PACKAGE / "encoders" / name) != pin:
            raise ValueError("changed encoder " + name)
    for tag, name in zip("AB", ENCODERS):
        run = subprocess.run([sys.executable, "-B", common.PACKAGE / "encoders" / name, "6", "8", "11", tag + ".cnf"],
                             cwd=folder, text=True, capture_output=True)
        if run.returncode:
            raise RuntimeError(run.stdout + run.stderr)
        print(tag, run.stdout.strip(), flush=True)
    if common.sha(folder / "A.cnf.json") != META["A"]:
        raise ValueError("metadata of encoder A differs")
    table = json.loads((folder / "B.cnf.map.json").read_bytes())["Y"]
    if {f"{i},{j}": v for i, j, v in table} != common.read_json(common.INPUTS / "metadata/B6.meta.json")["Y"]:
        raise ValueError("phase variables of encoder B differ")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    if not args.check:
        generate(args.out)
    print(check(args.out), "cube formula hashes and both base hashes agree with the public ledgers", flush=True)


if __name__ == "__main__":
    main()
