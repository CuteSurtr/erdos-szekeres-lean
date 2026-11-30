"""Write certificates/verdicts.tsv, controls.tsv and proofs.tsv from the raw record of certify.py (results.jsonl).

    python3 -B make_verdicts.py RUN_DIR [COMPRESSED_PROOFS_DIR] [REFERENCE.json]
The script refuses to write anything unless all 18 rows are accepted, both negative controls of every row are rejected,
the formula has the expected hash, cake_lpr printed back the same formula, and no file changed during the check.
REFERENCE.json is the record of 24 November 2026 (cases.json): the column says whether the trimmed proof is the same file.
"""
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
OUT = HERE.parent / "certificates"


def sha(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(8 << 20), b""):
            h.update(block)
    return h.hexdigest()


def main():
    run = Path(sys.argv[1])
    rows = [json.loads(x) for x in (run / "results.jsonl").read_text().splitlines() if x.strip()]
    cases = [x.split("\t") for x in (OUT / "cases.tsv").read_text().splitlines()[1:]]
    assert [r["case"] for r in sorted(rows, key=lambda r: [c[0] for c in cases].index(r["case"]))] == [c[0] for c in cases]
    rows = {r["case"]: r for r in rows}
    reference = {}
    if len(sys.argv) > 3:
        ref = json.loads(Path(sys.argv[3]).read_text())
        reference.update({f"small{r['points']}": r["lrat_sha256"] for r in ref["small"]})
        reference.update({f"deletion{r['n']}": r["trimmed_sha256"] for r in ref["Deletion"]})
        reference.update({f"triple{r['n']}": r["trimmed_sha256"] for r in ref["Triple"]})
    table, controls, proofs = [], [], []
    for name, family, n, writer, term, expected in cases:
        r = rows[name]
        assert r["accepted"] is True and r["cake_line"] == "s VERIFIED UNSAT", name
        assert r["cnf_sha256"] == expected and r["cnf_matches_reference"], name
        assert r["checker_parse_identical"] and r["hashes_unchanged_after_check"] and r["cadical_exit"] == 20, name
        assert r["control1_accepted"] is False and r["control2_accepted"] is False and r["control1_dropped_lines"] >= 1, name
        assert "VERIFIED" not in r["control1_line"] + r["control2_line"], name
        assert sha(run / "proofs" / (name + ".lrat")) == r["proof_sha256"], name
        assert sha(run / "cnf" / (name + ".cnf")) == expected, name
        same = "yes" if reference.get(name) == r["proof_sha256"] else ("no" if name in reference else "not compared")
        table.append([name, term, r["cnf_header"], r["cnf_bytes"], expected, r["proof_bytes"], r["proof_sha256"], r["cake_line"],
                      r["heap_mb"], r["stack_mb"], r["cake_seconds"], r["solve_seconds"], r["raw_bytes"], r["raw_sha256"], same])
        controls.append([name, r["control1_line"], r["control2_clause"], r["control2_line"]])
        if len(sys.argv) > 2:
            z = Path(sys.argv[2]) / (name + ".lrat.zst")
            proofs.append([name, r["proof_bytes"], r["proof_sha256"], z.name, z.stat().st_size, sha(z)])

    def write(name, head, body):
        (OUT / name).write_text("\n".join(["\t".join(head)] + ["\t".join(map(str, x)) for x in body]) + "\n")

    write("verdicts.tsv", ["case", "lean_term", "cnf_header", "cnf_bytes", "cnf_sha256", "proof_bytes", "proof_sha256", "cake_lpr_line",
                           "heap_mb", "stack_mb", "cake_seconds", "solve_seconds", "untrimmed_bytes", "untrimmed_sha256",
                           "proof_identical_to_24_nov_record"], table)
    write("controls.tsv", ["case", "proof_without_empty_clause", "weakened_clause", "proof_against_weakened_formula"], controls)
    if proofs:
        write("proofs.tsv", ["case", "proof_bytes", "proof_sha256", "compressed_file", "compressed_bytes", "compressed_sha256"], proofs)
    print(len(table), "rows accepted,", 2 * len(controls), "controls rejected,", sum(x[5] for x in table), "proof bytes")


if __name__ == "__main__":
    main()
