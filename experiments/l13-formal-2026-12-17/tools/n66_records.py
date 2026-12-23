"""Cross-check the archived N66 tables that accompany the two semantic certificate hypotheses."""

import csv
import re

from gen_data import ROOT, require


def table(path):
    with path.open() as f:
        return list(csv.DictReader(f, delimiter="\t"))


def valid_hash(value):
    return re.fullmatch(r"[0-9a-f]{64}", value) is not None


def main():
    formal = ROOT.parents[1] / "archive/es7-2026-10-19/results/FORMAL20261122"
    logs = formal / "n66-l15-rows/logs"
    cubes = table(logs / "m9_hash_binding.tsv")
    with (logs / "trim_all.tsv").open() as f:
        trims = list(csv.reader((line for line in f if not line.startswith("#")), delimiter="\t"))
    require(len(cubes) == len(trims) == len({r["cube"] for r in cubes}) == 105, "cube set")
    for i, (r, t) in enumerate(zip(cubes, trims, strict=True)):
        h = r["printed"]
        require(r["leaf"] == str(i) and t == [str(i), r["cube"], h, h, h, "MATCH"], f"cube {i} trim")
        require(valid_hash(h) and all(r[k] == h for k in ("campaign", "cert_json", "verify_json", "vfy15", "file")),
                f"cube {i} hash")
        require(r["verdict"] == "MATCH" and all(r[k] == "True" for k in ("e2", "level", "cube_eq")),
                f"cube {i} record")
    rows = table(logs / "m9rows.tsv")
    cake = table(formal / "n66-rowsvalid/logs/cake.tsv")
    checked = {(r["kind"], int(r["idx"])): r for r in cake}
    ids = {(k, i) for k, size in (("T", 421), ("C", 208)) for i in range(size)}
    require(len(rows) == len(cake) == 629 and checked.keys() == ids, "row checker set")
    require({(r["kind"], int(r["idx"])) for r in rows} == ids, "row printer set")
    for r in rows:
        key = (r["kind"], int(r["idx"]))
        c = checked[key]
        h = r["printed"]
        require(valid_hash(h) and h == r["vbfile"] == r["vbjson"] == c["cnf_sha256"], f"{key} hash")
        require(c["id"] == r["id"] and valid_hash(c["lrat_sha256"]), f"{key} identity")
        require(c["verdict"] == r["fresh_rv"] == "1" and c["result"] == "ACCEPT" and r["result"] == "MATCH",
                f"{key} checker record")
        expected = ("trimmed_cake_exact;fullMATCH;full=243fa74ce2220fa3ee5e9c739541dac4005cb0967f8897083140be2bdfd606d3"
                    if key == ("T", 208) else "cake_exact")
        require(r["verdict"] == expected, f"{key} full or trimmed")
    print(f"The archived tables agree on {len(cubes)} cube records and {len({r['printed'] for r in cubes})} distinct texts.")
    print("The 421 template and 208 core rows match 629 archived ACCEPT records by key, ID and CNF hash.")
    print("Template 208 uses the recorded trimmed sub-CNF. The other 628 use full CNFs.")


if __name__ == "__main__":
    main()
