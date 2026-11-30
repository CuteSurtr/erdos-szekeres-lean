"""Compare the group receipts of a new run with the recorded ones of 25 November 2026, field by field.

Time stamps are ignored; compiled-object hashes are reported separately (they depend on the platform)."""
import argparse
import gzip
import json
from pathlib import Path

import certbuild as build

RECORDED = build.PACKAGE / "receipts/2026-11-25/certificates"
FAMILIES = {"recovered-groups": 13, "bracket-groups": 21, "chord-groups": 45, "orientation-groups": 256}
IGNORE = {"completed", "compiled_sha256"}


def key(record):
    return record.get("module") or record["group"]


def load(folder, name):
    with gzip.open(RECORDED / (name + ".jsonl.gz"), "rt") as stream:
        old = {key(r): r for r in map(json.loads, stream)}
    packed = folder / (name + ".jsonl.gz")
    if packed.is_file():
        with gzip.open(packed, "rt") as stream:
            new = {key(r): r for r in map(json.loads, stream)}
    else:
        new = {key(r): r for r in (json.loads(p.read_bytes()) for p in sorted((folder / name).glob("*.json")))}
    return old, new


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--receipts", type=Path, required=True)
    args = parser.parse_args()
    bad = 0
    for name, count in FAMILIES.items():
        old, new = load(args.receipts, name)
        if len(old) != count:
            raise ValueError("incomplete record " + name)
        equal, objects, differing = 0, 0, set()
        for k, record in new.items():
            fields = (set(record) | set(old[k])) - IGNORE
            wrong = [f for f in fields if record.get(f) != old[k].get(f)]
            # the template was renamed in this package, its content is unchanged
            if wrong == ["source_fingerprints"] and sorted(record["source_fingerprints"].values()) == sorted(old[k]["source_fingerprints"].values()):
                wrong = []
            equal += not wrong
            differing |= set(wrong)
            objects += record.get("compiled_sha256") is not None and record.get("compiled_sha256") == old[k].get("compiled_sha256")
        bad += len(new) - equal
        compared = f"{objects} with equal compiled objects" if any("compiled_sha256" in r for r in old.values()) else "object hashes not recorded"
        print(f"{name}: {len(new)} of {count} groups rebuilt, {equal} equal to the record in every field except the time stamp"
              f" ({compared})" + (f"; differing fields: {sorted(differing)}" if differing else ""))
    if bad:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
