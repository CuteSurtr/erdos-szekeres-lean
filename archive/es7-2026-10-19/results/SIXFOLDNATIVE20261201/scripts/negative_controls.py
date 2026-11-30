"""Negative controls for cake_lpr: damaged copies of one accepted core proof must be rejected.

Damage 1: the final (empty-clause) step loses its last hint.
Damage 2: one literal of a derived clause near the middle of the proof is negated (a clause that a later step uses).
Damage 3: an early addition line that a later step uses is removed.
Damage 4: one input clause that the proof uses is removed from core.cnf (the proof is unchanged).
With --formulas and --expand-core two controls on the complete cube formula are added: the renumbered proof without the last
hint of its last step, and the sound renumbered proof against the formula with one cube unit negated.
A control counts only if cake_lpr does not print the line `s VERIFIED UNSAT`."""
import argparse
from pathlib import Path
import subprocess
import tempfile

import common
import cores
import formulas


def first_used_after(lines, index, ident):
    key = str(ident)
    for i in range(index + 1, len(lines)):
        fields = lines[i].split()
        if fields[1] != b"d" and key.encode() in fields[fields.index(b"0", 1) + 1:-1]:
            return i
    return None


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--core", type=Path, required=True, help="folder with core.cnf.zst and core.lrat.zst")
    parser.add_argument("--scratch", type=Path, required=True)
    parser.add_argument("--cake-lpr", type=Path, required=True)
    parser.add_argument("--heap", type=int, default=2400)
    parser.add_argument("--formulas", type=Path)
    parser.add_argument("--expand-core", type=Path)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    args.scratch.mkdir(parents=True, exist_ok=True)
    record = common.read_json(args.core / "core.json")
    results = {}
    with tempfile.TemporaryDirectory(dir=args.scratch) as folder:
        d = Path(folder)
        for name in ("core.cnf", "core.lrat"):
            cores.unpack(args.core / (name + ".zst"), d / name)
        if (common.sha(d / "core.cnf"), common.sha(d / "core.lrat")) != (record["core_cnf_sha256"], record["core_lrat_sha256"]):
            raise ValueError("stored core differs")
        lines = (d / "core.lrat").read_bytes().splitlines(keepends=True)
        additions = [i for i, l in enumerate(lines) if l.split(None, 2)[1] != b"d"]

        def run(kind, cnf, proof, note):
            accepted, text = cores.cake(args.cake_lpr, cnf, proof, args.heap)
            results[kind] = dict(note=note, accepted=accepted, output=text[:200].replace(str(d), "SCRATCH"),
                                 cnf_sha256=common.sha(cnf), proof_sha256=common.sha(proof))
            print(kind, "accepted" if accepted else "rejected:", "" if accepted else text[:100].replace(str(d), "SCRATCH"), flush=True)

        # 1
        last = additions[-1]
        fields = lines[last].split()
        bad = d / "bad.lrat"
        with bad.open("wb") as out:
            out.writelines(lines[:last] + [b" ".join(fields[:-2] + [b"0"]) + b"\n"] + lines[last + 1:])
        run("last_step_without_its_last_hint", d / "core.cnf", bad, "step " + fields[0].decode())
        # 2
        for i in additions[len(additions) // 2:]:
            fields = lines[i].split()
            if fields.index(b"0", 1) >= 2 and first_used_after(lines, i, int(fields[0])) is not None:
                break
        flipped = fields[1][1:] if fields[1].startswith(b"-") else b"-" + fields[1]
        with bad.open("wb") as out:
            out.writelines(lines[:i] + [b" ".join([fields[0], flipped] + fields[2:]) + b"\n"] + lines[i + 1:])
        run("literal_negated", d / "core.cnf", bad, "step " + fields[0].decode())
        # 3
        for i in additions[10:]:
            fields = lines[i].split()
            if first_used_after(lines, i, int(fields[0])) is not None:
                break
        with bad.open("wb") as out:
            out.writelines(lines[:i] + lines[i + 1:])
        run("used_step_removed", d / "core.cnf", bad, "step " + fields[0].decode())
        # 4: drop the last input clause that the first 1,000 steps use, keep the clause count in the header
        used = set()
        for i in additions[:1000]:
            f = lines[i].split()
            used.update(int(x) for x in f[f.index(b"0", 1) + 1:-1] if 0 < int(x) <= record["selected_clauses"])
        drop = max(used)
        body = (d / "core.cnf").read_bytes().splitlines(keepends=True)
        body[drop] = b"1 -1 0\n"
        bad_cnf = d / "bad.cnf"
        with bad_cnf.open("wb") as out:
            out.writelines(body)
        run("used_input_clause_replaced_by_a_tautology", bad_cnf, d / "core.lrat", "input clause " + str(drop))
        # 5 and 6: the complete cube formula
        if args.formulas and args.expand_core:
            cores.unpack(args.core / "positions.txt.zst", d / "positions.txt")
            tag, cube = record["case"].split("/")
            literals = formulas.cube_literals(tag, cube)
            full = d / "full.lrat"
            subprocess.run([args.expand_core, d / "positions.txt", d / "core.lrat", str(formulas.CLAUSES + 6), full], check=True)
            lines = full.read_bytes().splitlines(keepends=True)
            last = max(i for i, l in enumerate(lines) if l.split(None, 2)[1] != b"d")
            fields = lines[last].split()
            with bad.open("wb") as out:
                out.writelines(lines[:last] + [b" ".join(fields[:-2] + [b"0"]) + b"\n"] + lines[last + 1:])
            formulas.write_cube(args.formulas / (tag + ".cnf"), literals, d / "cube.cnf")
            run("full_formula_last_step_without_its_last_hint", d / "cube.cnf", bad, "step " + fields[0].decode())
            formulas.write_cube(args.formulas / (tag + ".cnf"), [-literals[0]] + literals[1:], d / "cube.cnf")
            run("full_formula_with_one_cube_unit_negated", d / "cube.cnf", full, "unit " + str(literals[0]))
    if any(r["accepted"] for r in results.values()):
        raise SystemExit("a damaged proof was accepted")
    common.save(args.out, dict(case=record["case"], cake_lpr_sha256=common.sha(args.cake_lpr), controls=results))
    print("all", len(results), "damaged proofs rejected", flush=True)


if __name__ == "__main__":
    main()
