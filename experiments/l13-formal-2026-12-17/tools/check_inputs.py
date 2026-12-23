"""Check local archive sources, objects, and the imports actually selected by formal-env."""
import argparse
import csv
import functools
import os
from pathlib import Path

from bind_rows import digest
from gen_data import ROOT, require


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--full-fv", action="store_true",
                        help="also verify every imported object in the FV302 acceptance table")
    args = parser.parse_args()
    arch = ROOT.parents[1] / "archive/es7-2026-10-19/results"
    prev = Path(os.environ["L13_PRIOR"])
    roots = list(map(Path, os.environ["LEAN_PATH"].split(":")))
    hashed = functools.lru_cache(maxsize=None)(digest)
    def resolved(mod):
        rel = Path(*mod.split(".")).with_suffix(".olean")
        for r in roots:
            if (r / rel.parts[0]).exists():
                require((r / rel).is_file(), f"shadowed {mod}: {r}")
                return (r / rel).resolve()
        raise ValueError(f"missing {mod}")

    archives = {"ES301ROWS":"es301rows", "RES117LEAN":"res117", "N857LEAN":"n857",
                "RES116LEAN":"res116", "E3LEAN":"e3"}
    for name, stage in archives.items():
        a = arch / (name+"20261216")
        count = 0
        for row in csv.reader((a / "logs/build.tsv").read_text().splitlines(), delimiter="\t"):
            if row[0] == "module":
                continue
            if len(row) == 6:
                mod, src_pin, obj_pin, _, _, rc = row
            else:
                mod, rc, src_pin, obj_pin, *_ = row
            rel = Path(*mod.split("."))
            src = a / "src" / rel.with_suffix(".lean")
            if not src.is_file() and mod.startswith("EncB."):
                src = arch / "ENCBLEAN" / rel.with_suffix(".lean")
            if not src.is_file() and mod.startswith("ErdosSzekeres."):
                src = ROOT.parents[1] / rel.with_suffix(".lean")
            obj = prev / f"work_{stage}/olean" / rel.with_suffix(".olean")
            require(rc == "0" and hashed(src.resolve()) == src_pin and hashed(obj.resolve()) == obj_pin,
                    f"source or old object {mod}")
            require(hashed(resolved(mod)) == obj_pin, f"selected object differs: {mod}")
            count += 1
        print(f"{name}: {count} source, prior object and selected object matches", flush=True)

    formal = arch / "FORMAL20261122"
    table = formal / "combined/data/n66_oleans2.tsv"
    with table.open() as f:
        n66 = list(csv.DictReader(f, delimiter="\t"))
    for r in n66:
        require(hashed(resolved(r["module"])) == r["olean_sha256"], r["module"])
    print(f"N66 level-15 stores: {len(n66)} selected objects match", flush=True)

    base = "Residual32Bridge2650.Rows"
    base_path = resolved(base)
    reference = formal / "fv304-audit/verify/data/closure_rv_hashes.tsv"
    rows = [line.split("\t") for line in reference.read_text().splitlines() if "/Residual32Bridge2650/Rows.olean\t" in line]
    require(len(rows) == 1 and rows[0][1] == hashed(base_path), base)
    print(f"{base} {hashed(base_path)}", flush=True)

    with (formal / "fv302/acceptance/data/closure302.tsv").open() as f:
        closure = list(csv.DictReader(f, delimiter="\t"))
    wanted = {"BalancedBudgetsZZsN", "E302ZZ.Final"}
    sel = closure if args.full_fv else [r for r in closure if r["module"] in wanted]
    require(wanted <= {r["module"] for r in sel}, "FV302 table keys")
    for r in sel:
        require(hashed(resolved(r["module"])) == r["olean_sha256"], "FV302 " + r["module"])
    print(f"FV302 acceptance table: {len(sel)} selected objects match", flush=True)


if __name__ == "__main__":
    main()
