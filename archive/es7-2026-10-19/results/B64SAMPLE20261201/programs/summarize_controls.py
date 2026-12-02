"""Count the verdicts of both programs on the damaged files.  Usage: summarize_controls.py WORK"""
import collections, json, sys
from pathlib import Path
OUT = Path(sys.argv[1]) / "out"
made = json.loads((OUT / "controls-made.json").read_bytes())
tab, problems, reasons = {}, [], collections.Counter()
for b in (64, 65):
    L = [l.split("\t") for l in (OUT / f"list-controls-{b}.tsv").read_text().splitlines()]
    A, B = ((OUT / f"controls-{x}-{b}.tsv").read_text().splitlines() for x in "AB")
    if not len(L) == len(A) == len(B):
        problems.append("number of lines")
    for (k, p), a, c in zip(L, A, B):
        fam = made["families"][p]
        a, c = a.split("\t"), c.split("\t")
        t = tab.setdefault(fam, dict(files=0, refused_by_A=0, refused_by_B=0, same_reason=0))
        t["files"] += 1
        t["refused_by_A"] += a[1] == "REJECTED"
        t["refused_by_B"] += c[1] == "REJECTED"
        t["same_reason"] += a[1:3] == c[1:3]
        reasons[fam, a[2].split(" (")[0] if a[1] == "REJECTED" else "ACCEPTED"] += 1
        if not (a[0] == c[0] == k and a[1] == c[1] == "REJECTED"):
            problems.append(f"{fam} {k}: {a[:3]} {c[:3]}")
total = {n: sum(t[n] for t in tab.values()) for n in ("files", "refused_by_A", "refused_by_B", "same_reason")}
out = dict(total=total, families=tab, reasons_of_A={f"{f}: {r}": n for (f, r), n in sorted(reasons.items())}, skipped=made["skipped"], single_changes_of_the_least_margin_leaf=made["single_changes"], problems=problems)
(OUT / "controls.json").write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps({k: v for k, v in out.items()}, indent=1))
