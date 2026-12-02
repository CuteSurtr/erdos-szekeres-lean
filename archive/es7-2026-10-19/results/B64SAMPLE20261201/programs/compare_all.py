"""Compare the outputs of both tree checkers on all stored trees with each other and with the receipts.  Usage: compare_all.py WORK"""
import collections, hashlib, json, sys
from pathlib import Path
OUT = Path(sys.argv[1]) / "out"
items = json.loads((OUT / "all-items.json").read_bytes())
A, B = ((OUT / f"all-{x}.tsv").read_text().splitlines() for x in "AB")
problems = [] if len(A) == len(B) == len(items) else ["number of lines"]
tot = collections.OrderedDict()
least, wmax, deepest = None, 0, 0
for (src, k, _, leaves, depth, nodes, m1, sha), a, b in zip(items, A, B):
    f = a.split("\t")
    if a != b:
        problems.append(f"programs differ: {src} {k}")
    if f[0] != str(k) or f[1] != "ACCEPTED" or list(map(int, f[2:6])) != [nodes, leaves, depth, m1] or m1 < 1 or int(f[8]) >= 1 << 22:
        problems.append(f"{src} {k}: {a[:80]}")
    t = tot.setdefault(src, dict(trees=0, contexts=set(), leaves=0, weights=0))
    t["trees"] += 1
    t["contexts"].add(k)
    t["leaves"] += int(f[3])
    t["weights"] += int(f[9])
    least = m1 if least is None else min(least, m1)
    wmax, deepest = max(wmax, int(f[8])), max(deepest, depth)
by = collections.defaultdict(list)
for it in items:
    by[it[1]].append(it[0])
for t in tot.values():
    t["contexts"] = len(t["contexts"])
out = dict(trees=len(items), distinct_contexts=len(by), leaves=sum(t["leaves"] for t in tot.values()), by_store=tot, least_margin=least, largest_weight_sum=wmax, deepest=deepest,
           sha256_of_both_outputs=hashlib.sha256((OUT / "all-A.tsv").read_bytes()).hexdigest(), problems=problems)
(OUT / "all.json").write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
