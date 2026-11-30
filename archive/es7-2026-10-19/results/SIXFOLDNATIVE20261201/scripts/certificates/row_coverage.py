"""Check the row coverage across the three orientation-type collections: every row of cuts.clauses (10,917),
cuts_verified.clauses (10,608) and blocked.clauses (101) is covered by exactly one group record.

Reads either the reduced 25 November receipts of the package (default) or a folder of new receipts (--receipts)."""
import argparse
import csv
import gzip
import hashlib
import json
from pathlib import Path

import certbuild as build

RECORDED = build.PACKAGE / "receipts/2026-11-25/certificates"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def exact(numbers, expected, label):
    if sorted(numbers) != sorted(expected):
        raise ValueError("missing, repeated or unexpected row in " + label)


def groups(folder, name, count):
    if folder is None:
        with gzip.open(RECORDED / (name + ".jsonl.gz"), "rt") as stream:
            items = list(map(json.loads, stream))
    else:
        items = [json.loads(p.read_bytes()) for p in sorted((folder / name).glob("*.json"))]
    if len(items) != count or not all(r["independent_import"] for r in items):
        raise ValueError("incomplete imports: " + name)
    return items


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--receipts", type=Path)
    args = parser.parse_args()
    summary = json.loads((RECORDED / "orientation-summary.json").read_bytes())["historical_clauses"]
    recovered = json.loads((RECORDED / "recovered-summary.json").read_bytes())
    brackets = json.loads((RECORDED / "bracket-summary.json").read_bytes())
    pins = dict(summary["source_pins"], **{"blocked.clauses": summary["additional_assumptions_sha256"]})
    if pins["cuts.clauses"] != recovered["original_cut_sha256"] or pins["blocked.clauses"] != brackets["input_pins"]["blocked_file_sha256"]:
        raise ValueError("the summaries refer to different source files")
    files = {}
    for name, value in pins.items():
        raw = build.data(name)
        if sha(raw) != value:
            raise ValueError("changed input " + name)
        files[name] = raw.splitlines()
    inherited = groups(args.receipts, "orientation-groups", 256)
    fresh = groups(args.receipts, "recovered-groups", 13)
    blocked = groups(args.receipts, "bracket-groups", 21)
    raw = (build.INPUTS / "recovered-integer-witnesses.jsonl.gz").read_bytes()
    if sha(raw) != recovered["witnesses_sha256"]:
        raise ValueError("changed integer witnesses")
    witnesses = [json.loads(line) for line in gzip.decompress(raw).splitlines()]
    new_ids = [v for r in fresh for v in r["rows"]]
    exact(new_ids, (w["row"] for w in witnesses), "recovered witnesses")
    exact(new_ids, summary["unmatched_rows"]["cuts.clauses"], "rows without a saved witness")
    for w in witnesses:
        if sha(files["cuts.clauses"][w["row"] - 1]) != w["source_sha256"]:
            raise ValueError("a recovered witness points to different bytes")
    counts = {}
    for name in ("cuts.clauses", "cuts_verified.clauses"):
        old_ids = [v for r in inherited for v in r["historical_rows"].get(name, [])]
        additional = new_ids if name == "cuts.clauses" else []
        exact(old_ids + additional, range(1, len(files[name]) + 1), name)
        counts[name] = dict(rows=len(files[name]), archived_witnesses=len(old_ids), recovered_witnesses=len(additional))
    rows = [b for r in blocked for b in r["blocked_rows"]]
    exact((b["row"] for b in rows), range(1, len(files["blocked.clauses"]) + 1), "blocked.clauses")
    for b in rows:
        if sha(files["blocked.clauses"][b["row"] - 1]) != b["sha256"]:
            raise ValueError("an exclusion points to different bytes")
    print(json.dumps(dict(rows=counts, blocked_assignments=len(rows), groups=dict(orientation=len(inherited), recovered=len(fresh), brackets=len(blocked)))))


if __name__ == "__main__":
    main()
