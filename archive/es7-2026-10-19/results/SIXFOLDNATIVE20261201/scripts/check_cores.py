"""Re-check a stored core archive (the output of stage 4): hashes, the selection from the cube formula, and, with
--cake-lpr, a new cake_lpr run per core. Needs only Python, zstd, cake_lpr and the base formulas of stage 2."""
import argparse
import json
from pathlib import Path
import tempfile

import common
import cores
import formulas


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cores", type=Path, required=True)
    parser.add_argument("--formulas", type=Path, required=True)
    parser.add_argument("--scratch", type=Path, required=True)
    parser.add_argument("--cake-lpr", type=Path)
    parser.add_argument("--heap", type=int, default=2400)
    parser.add_argument("--case", action="append")
    args = parser.parse_args()
    args.scratch.mkdir(parents=True, exist_ok=True)
    formulas.check(args.formulas)
    good = 0
    for case in args.case or cores.order():
        folder = args.cores / case.replace("/", "")
        record = common.read_json(folder / "core.json")
        tag, cube = case.split("/")
        with tempfile.TemporaryDirectory(dir=args.scratch) as tmp:
            d = Path(tmp)
            for name in ("core.cnf", "core.lrat", "positions.txt"):
                cores.unpack(folder / (name + ".zst"), d / name)
                if common.sha(d / name) != record[name.replace(".", "_").replace("positions_txt", "positions") + "_sha256"]:
                    raise ValueError("stored file differs: " + case + " " + name)
            formulas.write_cube(args.formulas / (tag + ".cnf"), formulas.cube_literals(tag, cube), d / "cube.cnf")
            if common.sha(d / "cube.cnf") != formulas.history()[tag, cube]["cnf_sha256"]:
                raise ValueError("cube formula differs: " + case)
            cores.check_subset(d / "cube.cnf", d / "positions.txt", d / "core.cnf")
            verdict = ""
            if args.cake_lpr:
                accepted, text = cores.cake(args.cake_lpr, d / "core.cnf", d / "core.lrat", args.heap)
                if not accepted:
                    raise ValueError("cake_lpr rejected " + case)
                verdict = text
        good += 1
        print(case, "hashes and selection agree", verdict, flush=True)
    print(good, "cores checked", flush=True)


if __name__ == "__main__":
    main()
