"""The 24 raw LRAT traces (3 November 2026, CaDiCaL 3.0.1) and the cube formulas behind the leaves are the ones whose
hashes are public: inputs/ledgers/C6UPPER.SHA256SUMS.txt (a copy of results/C6UPPER/SHA256SUMS.txt) lists name, raw
SHA-256, container SHA-256 and raw size. None of them is one of the 96 proofs of the 6 November replay (CaDiCaL 2.1.3)
on which the CERTIFIED label of RESULTS row D1 rests."""
import csv
import json

import common

LEDGERS = common.INPUTS / "ledgers"


def main():
    raw, formulas_listed = {}, set()
    for line in (LEDGERS / "C6UPPER.SHA256SUMS.txt").read_text().splitlines():
        words = line.split()
        if len(words) == 4 and len(words[1]) == 64 and words[3].isdigit():
            raw.setdefault(words[1], (words[0], int(words[3])))
        elif len(words) == 2 and len(words[0]) == 64:
            formulas_listed.add(words[0])
    leaves = list(map(json.loads, (common.RECEIPTS / "2026-11-25/leaves.jsonl").read_text().splitlines()))
    later = set()
    for name in ("replay-2026-11-06.results.tsv", "noty12-2026-11-06.results.tsv"):
        with (LEDGERS / name).open() as stream:
            later |= {r["proof_sha256"] for r in csv.DictReader(stream, delimiter="\t")}
    good = sum(raw.get(r["archived_proof_sha256"]) == (r["cube"], r["historical_raw_proof_bytes"]) for r in leaves)
    print(good, "of", len(leaves), "raw trace hashes and sizes are in the public list;",
          sum(r["original_cnf_sha256"] in formulas_listed for r in leaves), "of", len(leaves), "cube formula hashes;",
          sum(r["archived_proof_sha256"] in later for r in leaves), "of them are among the", len(later), "distinct proof hashes of the 6 November replay")
    if good != len(leaves) or len(leaves) != 24:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
