"""Stage 4b. cake_lpr on the complete cube formulas: the stored core proof is renumbered for the formula (expand_core) and
checked against the cube CNF itself, whose SHA-256 is public. Only the exact line `s VERIFIED UNSAT` counts."""
import argparse
from pathlib import Path
import subprocess
import tempfile

import common
import cores
import formulas


def process(case, args):
    target = args.out / (case.replace("/", "") + ".json")
    if target.is_file():
        return common.read_json(target)
    folder = args.cores / case.replace("/", "")
    record = common.read_json(folder / "core.json")
    tag, cube = case.split("/")
    args.scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=args.scratch) as tmp:
        d = Path(tmp)
        for name in ("core.lrat", "positions.txt"):
            cores.unpack(folder / (name + ".zst"), d / name)
        if common.sha(d / "core.lrat") != record["core_lrat_sha256"] or common.sha(d / "positions.txt") != record["positions_sha256"]:
            raise ValueError("stored core differs: " + case)
        formulas.write_cube(args.formulas / (tag + ".cnf"), formulas.cube_literals(tag, cube), d / "cube.cnf")
        if common.sha(d / "cube.cnf") != formulas.history()[tag, cube]["cnf_sha256"]:
            raise ValueError("cube formula differs: " + case)
        subprocess.run([args.expand_core, d / "positions.txt", d / "core.lrat", str(formulas.CLAUSES + 6), d / "full.lrat"], check=True)
        (d / "core.lrat").unlink()
        proof_sha = common.sha(d / "full.lrat")
        accepted, text = cores.cake(args.cake_lpr, d / "cube.cnf", d / "full.lrat", args.heap, args.stack)
        result = dict(case=case, cube_cnf_sha256=record["cube_cnf_sha256"], core_lrat_sha256=record["core_lrat_sha256"],
                      full_lrat_sha256=proof_sha, full_lrat_bytes=(d / "full.lrat").stat().st_size, accepted=accepted,
                      cake_lpr_output=text[-300:], cake_lpr_sha256=common.sha(args.cake_lpr),
                      flags=[f"--CML_HEAP_SIZE={args.heap}", f"--CML_STACK_SIZE={args.stack}"])
    if not accepted:
        print(case, "NOT accepted:", text[-200:], flush=True)
        return result
    common.save(target, result)
    print(case, result["cake_lpr_output"], flush=True)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cores", type=Path, required=True)
    parser.add_argument("--formulas", type=Path, required=True)
    parser.add_argument("--scratch", type=Path, required=True)
    parser.add_argument("--expand-core", type=Path, required=True)
    parser.add_argument("--cake-lpr", type=Path, required=True)
    parser.add_argument("--heap", type=int, default=2800)
    parser.add_argument("--stack", type=int, default=400)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--case", action="append")
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    done = [process(case, args) for case in (args.case or cores.order())]
    print(sum(r["accepted"] for r in done), "of", len(done), "complete cube formulas accepted by cake_lpr", flush=True)
    if not all(r["accepted"] for r in done):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
