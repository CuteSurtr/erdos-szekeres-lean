#!/usr/bin/env python3
"""Check the SAT receipt ledger and reproduce cube printer checks with Python 3.8+."""

import argparse
import csv
import difflib
import hashlib
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path
import re
import subprocess
import sys


HERE = Path(__file__).resolve().parent
IDENTITY = ["family", "id", "cnf_sha256", "lrat_sha256"]
LEDGER = IDENTITY + ["checked_utc"]
RECEIPTS = IDENTITY + [
    "primary_checker", "primary_result", "primary_checked_utc", "second_checker",
    "second_checker_sha256", "second_result", "second_checked_utc", "source",
]
DETAILS = ["family", "id", "second_line_sha256", "cnf_bytes_in_second_line", "steps_in_second_line"]
PRINTS = ["family", "id", "index", "descriptor_sha256", "printed_bytes", "printed_sha256", "match"]
MEMBERS = ["family", "id", "index", "member", "bytes", "descriptor_sha256", "cnf_bytes", "cnf_sha256"]
COUNTS = {"N66 cube": 105, "N66 row": 629, "N857 cube": 416, "N857 row": 4035}
SHARED = {"c15_hooooh", "c15_hooohh", "c15_hohooh", "c15_hohohh",
          "c15_hhoooh", "c15_hhoohh", "c15_hhhooh", "c15_hhhohh"}
SHARED_PAIR = ("93548e48070ecd84d62a45419e5b1d6fff7dd55d8fd5913197da7ddf0954f25d",
               "4abc909157f4739095282820c516d755a3dcb0c20c8c7f61880ee934a2894e54")
CAKE = "s VERIFIED UNSAT"
STREAM = "s VERIFIED UNSAT (LratS, streaming RUP checker proved sound in Lean: TextUnsat)"
CORE = "s VERIFIED UNSAT (Std.Tactic.BVDecide.LRAT.check; sound by LRAT.check_sound)"
STREAM_HASH = "79f0aa0291552ee23236e20d164a1ab2da5250ad8008b53e6caeb699fbbded66"
BINARIES = {"lrats": STREAM_HASH, "LratS": STREAM_HASH,
            "leanlrat": "c92230f0a931976a12aa9e36395c6191a15bc6266edbf773759da9b80358da7c",
            "leanlrat2": "434655337cf912cc9554c9bb56245b4a8bd508ca5d041c3363f75ee6de2f94f9"}
T208 = "T_849f8a5e23a1fc77"
HASH = re.compile(r"[0-9a-f]{64}")


def require(test, message):
    if not test:
        raise ValueError(message)


def read_table(path, fields):
    rows = []
    with path.open(encoding="utf-8", newline="") as inp:
        reader = csv.reader(inp, delimiter="\t", strict=True)
        require(next(reader, None) == fields, f"{path.name}: unexpected columns")
        for line, cells in enumerate(reader, 2):
            require(len(cells) == len(fields), f"{path.name}:{line}: wrong field count")
            rows.append(dict(zip(fields, cells)))
    return rows


def digest_size(stream):
    digest = hashlib.sha256()
    size = 0
    while True:
        chunk = stream.read(1024 * 1024)
        if not chunk:
            return digest.hexdigest(), size
        digest.update(chunk)
        size += len(chunk)


def check_fingerprint(path, expected):
    with path.open("rb") as source:
        require(digest_size(source)[0] == expected, f"{path.name}: export fingerprint")


def utc_date(value, day_only):
    if day_only:
        return datetime.strptime(value, "%Y-%m-%d").date().isoformat()
    require(value.endswith("Z"), "timestamp requires Z")
    return datetime.fromisoformat(value[:-1] + "+00:00").date().isoformat()


def row_key(r):
    return r["family"], r["id"]


def check_shared():
    data = (HERE / "shared-n66-17dec.txt").read_bytes()
    require(hashlib.sha256(data).hexdigest() ==
            "63a8482a2e15d0606ed1b0346e632ba65aca7958729532414bc4a908f1d3daf0", "shared transcript digest")
    lines = data.decode("ascii").splitlines()
    stamp = datetime.fromisoformat(lines[0].rsplit(" ", 1)[1]).astimezone(timezone.utc)
    require(stamp.isoformat() == "2026-12-17T16:49:35+00:00", "shared transcript date")
    entries = {}
    for number, line in enumerate(lines[2:], 3):
        name = line.split()[0]
        expected = (f"{name} cnf={SHARED_PAIR[0][:16]} bytes=112 solver_rc=20 proof={SHARED_PAIR[1][:16]} "
                    f"proof_bytes=68 cake=[{CAKE}] lrats=[{STREAM[:40]}]")
        require(line == expected and name not in entries, f"shared line {number}")
        entries[name] = number
    require(set(entries) == SHARED, "shared leaf IDs")
    return entries


def check_dates_and_diff(ledger_path):
    corrected_path = HERE / "verdicts.corrected.tsv"
    corrected = read_table(corrected_path, LEDGER)
    ledger = read_table(ledger_path, LEDGER)
    require(len(corrected) == len(ledger) == sum(COUNTS.values()), "ledger row count")
    changed = 0
    for ref, row in zip(ledger, corrected):
        name = row["id"]
        require(all(ref[k] == row[k] for k in IDENTITY), f"ledger identity or order: {name}")
        require(row["checked_utc"] == "2026-12-17", f"corrected date: {name}")
        if ref["checked_utc"] != row["checked_utc"]:
            require(name in SHARED and ref["checked_utc"] == "2026-12-23", f"reference date: {name}")
            changed += 1
    require(changed in (0, 8), "incomplete date correction in reference ledger")
    new = corrected_path.read_bytes().splitlines(keepends=True)
    old = new.copy()
    for index, row in enumerate(corrected, 1):
        if row["id"] in SHARED:
            old[index] = new[index].rsplit(b"\t", 1)[0] + b"\t2026-12-23\n"
    diff = b"".join(difflib.diff_bytes(difflib.unified_diff, old, new, fromfile=b"verdicts.tsv",
                                      tofile=b"verdicts.corrected.tsv"))
    require(diff == (HERE / "verdicts.diff").read_bytes(), "ledger diff")
    require(hashlib.sha256(b"".join(old)).hexdigest() ==
            "a4830f19c6af6520a1b9919d9ea94f34a86fa21aa12ce867c26f56ff265015b4", "original ledger digest")
    print(f"Checked 5185 ordered ledger rows and the eight-cell diff. The reference differs in {changed} date cells.")
    return corrected


def check_receipts(ledger, shared):
    receipts = read_table(HERE / "receipts.tsv", RECEIPTS)
    details = read_table(HERE / "second-line-details.tsv", DETAILS)
    require(len(ledger) == len(receipts) == len(details), "receipt or second-line row count")
    families, pairs, checkers = Counter(), Counter(), Counter()
    by_key = {}
    for ref, r, line in zip(ledger, receipts, details):
        family, name = key = row_key(ref)
        require(key not in by_key and row_key(line) == key, f"duplicate or unordered receipt: {name}")
        require(all(r[k] == ref[k] for k in IDENTITY), f"receipt identity or digest: {name}")
        pair = (r["cnf_sha256"], r["lrat_sha256"])
        require(all(HASH.fullmatch(h) for h in pair), f"input digest: {name}")
        require(r["primary_checker"] == "cake_lpr" and r["primary_result"] == CAKE, f"primary result: {name}")
        require(utc_date(r["primary_checked_utc"], name in shared) == ref["checked_utc"], f"primary date: {name}")
        require(r["source"].strip(), f"receipt source: {name}")
        checker = {"N66 cube": "lrats", "N857 cube": "lrats", "N857 row": "LratS",
                   "N66 row": "leanlrat2" if name == T208 else "leanlrat"}[family]
        require(r["second_checker"] == checker and r["second_checker_sha256"] == BINARIES[checker],
                f"second checker: {name}")
        stream = checker in ("LratS", "lrats")
        require(r["second_result"] == (STREAM if stream else CORE), f"second result: {name}")
        day = {"N66 cube": "2026-11-30", "N66 row": "2026-11-25"}.get(family, "2026-12-17")
        require(utc_date(r["second_checked_utc"], family == "N66 row") == day, f"second date: {name}")
        size, steps = line["cnf_bytes_in_second_line"], line["steps_in_second_line"]
        require(HASH.fullmatch(line["second_line_sha256"]), f"second line digest: {name}")
        if stream:
            require(all(re.fullmatch(r"[1-9][0-9]*", v) for v in (size, steps)), f"streaming line fields: {name}")
        else:
            require((size, steps) == ("", "") and
                    line["second_line_sha256"] == hashlib.sha256(CORE.encode()).hexdigest(), f"core line: {name}")
        if name in shared:
            require(family == "N66 cube" and pair == SHARED_PAIR and size == "112" and
                    f"2026-12-17T16:49:35Z line {shared[name]} " in r["source"], f"shared receipt: {name}")
        by_key[key] = (ref, size)
        families[family] += 1
        pairs[pair] += 1
        checkers[checker] += 1
    require(families == COUNTS and len(pairs) == 5178 and pairs[SHARED_PAIR] == 8, "family or distinct pair counts")
    require(checkers == {"lrats": 521, "LratS": 4035, "leanlrat": 628, "leanlrat2": 1}, "checker counts")
    check_fingerprint(HERE / "receipts.tsv", "e67eea95a567bb0329915ea51cb49f5546da01dd2df0dfe983005e498dd8cc2c")
    check_fingerprint(HERE / "second-line-details.tsv",
                      "ccfffc12db5ef8d70898bb7f34e3750bbf0d1851ed0a78fc62d4447713d30daa")
    print("Matched 5185 primary and 5185 second successes for 5178 distinct CNF/LRAT pairs.")
    print("Counted 105 N66 cubes, 629 N66 rows, 416 L13 cubes and 4035 L13 rows.")
    print("Matched 521 lrats, 4035 LratS, 628 leanlrat and 1 leanlrat2 receipts.")
    print("Matched both digest prefixes and verdict text for eight N66 leaves at 2026-12-17T16:49:35Z.")
    return by_key


def cube_index(ledger):
    groups = {family: [r for r in ledger if r["family"] == family] for family in ("N66 cube", "N857 cube")}
    return {row_key(row): str(index) for group in groups.values() for index, row in enumerate(group)
            if row["id"] not in SHARED}


def check_prints(path, ledger, receipts):
    expected = cube_index(ledger)
    prints = read_table(path, PRINTS)
    require([row_key(r) for r in prints] == list(expected), "printer coverage or order")
    totals = Counter()
    for r in prints:
        family, name = key = row_key(r)
        ref, size = receipts[key]
        require(r["index"] == expected[key] and r["match"] == "yes" and
                r["printed_bytes"] == size and r["printed_sha256"] == ref["cnf_sha256"] and
                HASH.fullmatch(r["descriptor_sha256"]), f"printer result: {name}")
        totals[family] += int(size)
    check_fingerprint(path, "9402641e722ac55b73e5b0435c5d2597cd4dd95624cd0d18d3bd39dc850873a9")
    print(f"Checked printer records for 97/97 N66 and 416/416 L13 matches across {sum(totals.values())} DIMACS bytes.")
    return prints


def check_members(path, prints):
    rows = read_table(path, MEMBERS)
    require([row_key(r) for r in rows] == [row_key(r) for r in prints], "member coverage or order")
    for m, p in zip(rows, prints):
        family, name = row_key(m)
        expected = (f"descriptors/n66-level15/{p['index']}.txt" if family == "N66 cube"
                    else f"descriptors/l13/{name}.bin")
        require(m["member"] == expected and m["index"] == p["index"] and
                m["descriptor_sha256"] == p["descriptor_sha256"] and m["cnf_bytes"] == p["printed_bytes"]
                and m["cnf_sha256"] == p["printed_sha256"] and re.fullmatch(r"[1-9][0-9]*", m["bytes"]),
                f"descriptor manifest: {name}")
    total = sum(int(r["bytes"]) for r in rows)
    require(total == 908456809, "descriptor byte total")
    check_fingerprint(path, "87e155bc825391a121606845aacf783e9c205790510f927e5bf97ae6b25e385d")
    print(f"Checked {len(rows)} ordered external members totaling {total} descriptor bytes in the manifest.")
    return rows


def replay(rows, root, n66, l13, selected):
    programs = {family: exe.resolve() for family, exe in (("N66 cube", n66), ("N857 cube", l13)) if exe}
    chosen = [r for r in rows if r["family"] in programs and (not selected or r["id"] in selected)]
    require(not selected or set(selected) == {r["id"] for r in chosen}, "unmatched selection for supplied printers")
    for r in chosen:
        family, name = row_key(r)
        member = root / r["member"]
        with member.open("rb") as source:
            require(digest_size(source) == (r["descriptor_sha256"], int(r["bytes"])), f"descriptor bytes: {name}")
        args = ["trim", r["index"]] if family == "N66 cube" else ["13", "cube", r["index"]]
        with subprocess.Popen([programs[family], *args, member], stdout=subprocess.PIPE) as p:
            actual = digest_size(p.stdout)
            require(p.wait() == 0 and actual == (r["cnf_sha256"], int(r["cnf_bytes"])), f"live printer: {name}")
    print(f"Matched {len(chosen)} live printer outputs against the manifest and ledger.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ledger", type=Path, default=HERE / "verdicts.corrected.tsv",
                        help="reference verdicts.tsv, either dated edition")
    parser.add_argument("--members", type=Path, help="external descriptors.members.tsv")
    parser.add_argument("--descriptor-root", type=Path, help="directory containing the extracted descriptors tree")
    parser.add_argument("--n66-printer", type=Path, help="path to n66r15print")
    parser.add_argument("--l13-printer", type=Path, help="path to n857print")
    parser.add_argument("--id", action="append", help="check this leaf with a supplied printer (repeatable)")
    args = parser.parse_args()
    live = bool(args.n66_printer or args.l13_printer)
    if live and not (args.members and args.descriptor_root):
        parser.error("live printers require --members and --descriptor-root")
    if (args.id or args.descriptor_root) and not live:
        parser.error("--id and --descriptor-root require a printer")
    ledger = check_dates_and_diff(args.ledger)
    receipts = check_receipts(ledger, check_shared())
    prints = check_prints(HERE / "printer-checks.tsv", ledger, receipts)
    if args.members:
        rows = check_members(args.members, prints)
        if live:
            replay(rows, args.descriptor_root, args.n66_printer, args.l13_printer, args.id)


if __name__ == "__main__":
    try:
        main()
    except (ValueError, OSError, csv.Error, KeyError) as exc:
        sys.exit(f"Verification failed: {exc}")
