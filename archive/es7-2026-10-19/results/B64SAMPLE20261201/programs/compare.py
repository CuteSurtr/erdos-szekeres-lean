"""Compare the outputs of the tree checkers with each other, with the receipts and with the decoded tapes; write the per-tree table and the counts per stratum.
Usage: compare.py WORK"""
import json, sys
from pathlib import Path
W = Path(sys.argv[1])
OUT = W / "out"
items = json.loads((OUT / "items.json").read_bytes())
A, B = ((OUT / f"sample-{x}.tsv").read_text().splitlines() for x in "AB")
tapes = json.loads((OUT / "tapes.json").read_bytes())
by = {}
for t in tapes["tapes"]:
    by[(t["kind"], t["module"], t["ctx"])] = t
problems, comparisons = [], 0


def test(ok, what):
    global comparisons
    comparisons += 1
    if not ok:
        problems.append(what)


test(len(A) == len(B) == len(items), "number of lines")
strata, rows = {}, []
for it, a, b in zip(items, A, B):
    f = a.split("\t")
    label = f"{it['source']} {it['ctx']}"
    test(a == b, f"programs A and B differ: {label}")
    test(f[0] == str(it["ctx"]) and f[1] == "ACCEPTED", f"not accepted: {label}")
    nodes, leaves, depth, m1, m2, m3, wmax, entries, dropped = map(int, f[2:11])
    digest = f[11]
    test((nodes, leaves, depth, m1) == (it["nodes"], it["leaves"], it["depth"], it["min1"]), f"nodes, leaves, depth or minimum margin differ from receipt or result: {label}")
    test(m1 > 0 and m2 > 0 and m3 > 0 and wmax < 1 << 22 and nodes == 2 * leaves - 1, f"margins or bounds: {label}")
    cand = [t for (kind, mod, c), t in by.items() if c == it["ctx"] and
            (kind == {"bundle": "bundle group", "covering": "covering", "pilots": "pilots"}.get(it["stratum"]) or (kind == "recomputed" and mod.endswith(f"({it['source']})")))]
    test(len(cand) == 1, f"tape found: {label}")
    for t in cand:
        test(t["accepted"] and (t["leaves"], t["min2"], t["wmax"]) == (leaves, m2, wmax) and t["fuel"] == t["deepest"] == depth, f"tape differs: {label}")
    s = strata.setdefault(it["stratum"], dict(trees=0, contexts=set(), leaves=0, nodes=0, weights=0, dropped=0, min1=None, min2=None, min3=None, deepest=0, weight_sum_max=0, bytes=0))
    s["trees"] += 1
    s["contexts"].add(it["ctx"])
    s["leaves"] += leaves
    s["nodes"] += nodes
    s["weights"] += entries
    s["dropped"] += dropped
    s["bytes"] += it["bytes"]
    s["deepest"] = max(s["deepest"], depth)
    s["weight_sum_max"] = max(s["weight_sum_max"], wmax)
    for n, v in (("min1", m1), ("min2", m2), ("min3", m3)):
        s[n] = v if s[n] is None else min(s[n], v)
    rows.append([it["stratum"], it["source"], it["ctx"], nodes, leaves, depth, m1, m2, m3, wmax, entries, dropped, it["tree_sha256"], digest])
for s in strata.values():
    s["contexts"] = len(s["contexts"])
(OUT / "sample-trees.tsv").write_text("stratum\tsource\tcontext\tnodes\tleaves\tdepth\tmin_margin1\tmin_margin2\tmin_margin3\tmax_weight_sum\tweights\tsatisfied_rows\ttree_sha256\tleaf_digest\n"
                                      + "".join("\t".join(map(str, r)) + "\n" for r in rows))
ctxs = {it["ctx"] for it in items}
summary = dict(trees=len(items), distinct_contexts=len(ctxs), leaves=sum(r[4] for r in rows), strata=strata, comparisons=comparisons, problems=problems,
               leaf_counts_of_the_bundle_trees_equal_to_the_public_export=dict(equal=sum(i["public_leaves"] == i["leaves"] for i in items if i["source"] == "bundle"), trees=sum(i["source"] == "bundle" for i in items)))
(OUT / "compare.json").write_text(json.dumps(summary, indent=1) + "\n")
print(json.dumps(summary, indent=1))
