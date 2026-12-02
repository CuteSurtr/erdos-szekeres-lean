"""Write damaged copies of the sampled trees.  Every copy is a wrong certificate or a malformed file, and both tree checkers must refuse it.
"Wrong" is decided by exact arithmetic on the damaged leaf: a weight or capacity change is used only if margin2 <= 0 afterwards (then margin1 <= 0 too); the choice of
leaf, weight or node is made by a seeded SHA-256 order, so it is fixed before any checker is run.
Families written for every tree: one-weight-to-zero, one-weight-minus-1, leaf-removed-sibling-promoted, leaf-pending.  The other families: the first 24 trees in seeded order.
Usage: make_controls.py WORK      (writes WORK/data/controls/*.json.gz and WORK/out/list-controls-*.tsv, WORK/out/controls-made.json)"""
import gzip, hashlib, json, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import treecheck as A

W = Path(sys.argv[1])
OUT, D = W / "out", W / "data/controls"
D.mkdir(parents=True, exist_ok=True)
rows = A.load_catalog(W / "inputs/balanced-v2-source.json")
table, _ = A.load_contexts(W / "inputs/contexts.jsonl")
items = json.loads((OUT / "items.json").read_bytes())
SEED = "b64sample-2026-12-01"
rank = lambda *x: hashlib.sha256(":".join(map(str, (SEED,) + x)).encode()).hexdigest()
full = {i for i in sorted(range(len(items)), key=lambda i: rank("controls", items[i]["source"], items[i]["ctx"]))[:24]}
lists = {64: [], 65: []}
made, skipped, stats = {}, {}, dict(zero_total=0, zero_rejected=0, minus_total=0, minus_rejected=0, plus_total=0, plus_rejected=0, promote_total=0, promote_rejected=0)
families_seen = []


def write(it, n, family, tree, raw=None, budget=64, expect_k=None):
    path = D / f"{n:03d}-{it['ctx']}-{family}.json.gz"
    data = raw if raw is not None else gzip.compress(json.dumps(tree, separators=(",", ":")).encode(), 1)
    path.write_bytes(data)
    lists[budget].append((it["ctx"] if expect_k is None else expect_k, path, family))
    made[family] = made.get(family, 0) + 1


def skip(family):
    skipped[family] = skipped.get(family, 0) + 1


def margins(m, o, leaf):
    return A.leaf_margins(rows, 64, m, o, leaf)[4:]


for n, it in enumerate(items):
    raw = Path(it["path"]).read_bytes()
    tree = A.strict(gzip.decompress(raw))
    nodes, k = tree["nodes"], it["ctx"]
    leaves, parent = [], {}
    stack = [(0, frozenset(table[k]["missing"]), frozenset(table[k]["occupied"]))]
    while stack:
        i, m, o = stack.pop()
        x = nodes[i]
        if x["type"] == "branch":
            v = x["vertex"]
            parent[x["zero"]], parent[x["one"]] = (i, "zero", m, o), (i, "one", m, o)
            stack += [(x["one"], m | {v}, o), (x["zero"], m, o | {v})]
        else:
            leaves.append((margins(m, o, x)[0], i, m, o))
    low = min(leaves, key=lambda t: t[0])          # first leaf (zero-first preorder) with the least margin
    _, li, lm, lo = low
    leaf = nodes[li]

    def with_node(changes, **head):
        t = dict(tree, **head)
        t["nodes"] = [changes.get(i, x) for i, x in enumerate(nodes)]
        return t

    def variant(a, w):
        ws = [list(e) for e in leaf["weights"]]
        ws[a][1] = w
        return dict(leaf, weights=ws)
    entries = sorted(range(len(leaf["weights"])), key=lambda a: rank("entry", it["source"], k, a))
    zero = minus = plus = None
    for a in entries:
        w = leaf["weights"][a][1]
        for name, nw in (("zero", 0), ("minus", w - 1), ("plus", w + 1000000)):
            mm = margins(lm, lo, variant(a, nw))
            stats[name + "_total"] += 1
            if mm[0] <= 0:
                stats[name + "_rejected"] += 1
            if mm[1] <= 0:
                if name == "zero" and zero is None:
                    zero = variant(a, nw)
                if name == "minus" and minus is None:
                    minus = variant(a, nw)
                if name == "plus" and plus is None:
                    plus = variant(a, nw)
    for family, lf in (("one-weight-to-zero", zero), ("one-weight-minus-1", minus)):
        if lf is None:
            skip(family)
        else:
            write(it, n, family, with_node({li: lf}))
    # a leaf is removed: its parent is replaced by the sibling, which must then close the larger box and does not
    promoted = None
    for _, i, m, o in sorted(leaves, key=lambda t: rank("remove", it["source"], k, t[1])):
        if i not in parent:
            continue
        p, side, pm, po = parent[i]
        sib = nodes[p]["one" if side == "zero" else "zero"]
        if nodes[sib]["type"] != "weighted":
            continue
        stats["promote_total"] += 1
        mm = margins(pm, po, nodes[sib])
        if mm[0] <= 0:
            stats["promote_rejected"] += 1
        if mm[1] <= 0 and promoted is None:
            promoted = (i, p, sib)
        if stats["promote_total"] > 0 and promoted is not None and n not in full:
            break
    if promoted is None:
        skip("leaf-removed-sibling-promoted")
    else:
        i, p, sib = promoted
        keep = [j for j in range(len(nodes)) if j not in (i, sib)]
        new = {j: c for c, j in enumerate(keep)}
        out = []
        for j in keep:
            x = nodes[sib] if j == p else nodes[j]
            if x["type"] == "branch":
                x = dict(x, zero=new[x["zero"]], one=new[x["one"]])
            out.append(x)
        write(it, n, "leaf-removed-sibling-promoted", dict(tree, nodes=out))
    some = min((i for _, i, _, _ in leaves), key=lambda i: rank("pending", it["source"], k, i))
    write(it, n, "leaf-pending", with_node({some: {"type": "pending"}}))
    if n not in full:
        continue
    if plus is None:
        skip("one-weight-plus-1000000")
    else:
        write(it, n, "one-weight-plus-1000000", with_node({li: plus}))
    c = leaf["capacity"]
    cap = next((dict(leaf, capacity=x) for x in (c + 1, c - 1) if margins(lm, lo, dict(leaf, capacity=x))[1] <= 0), None)
    write(it, n, "capacity-changed-by-1", with_node({li: cap})) if cap else skip("capacity-changed-by-1")
    write(it, n, "all-weights-of-a-leaf-zero", with_node({li: dict(leaf, weights=[[r, 0] for r, _ in leaf["weights"]])}))
    write(it, n, "leaf-deleted-from-the-list", dict(tree, nodes=nodes[:some] + nodes[some + 1:]))
    write(it, n, "last-node-deleted", dict(tree, nodes=nodes[:-1]))
    branch = min((i for i, x in enumerate(nodes) if x["type"] == "branch"), key=lambda i: rank("branch", it["source"], k, i))
    b = nodes[branch]
    write(it, n, "child-pointer-redirected", with_node({branch: dict(b, one=b["zero"])}))
    write(it, n, "children-of-the-root-swapped", with_node({0: dict(nodes[0], zero=nodes[0]["one"], one=nodes[0]["zero"])}))
    write(it, n, "split-on-a-fixed-state", with_node({branch: dict(b, vertex=(table[k]["missing"] + table[k]["occupied"])[0])}))
    write(it, n, "split-state-252", with_node({branch: dict(b, vertex=252)}))
    write(it, n, "row-3131", with_node({li: dict(leaf, weights=leaf["weights"] + [[3131, 1]])}))
    write(it, n, "row-listed-twice", with_node({li: dict(leaf, weights=leaf["weights"] + [[leaf["weights"][0][0], 1]])}))
    write(it, n, "negative-weight", with_node({li: variant(0, -leaf["weights"][0][1])}))
    write(it, n, "weight-not-an-integer", with_node({li: variant(0, float(leaf["weights"][0][1]))}))
    write(it, n, "weight-true", with_node({li: variant(0, True)}))
    write(it, n, "negative-capacity", with_node({li: dict(leaf, capacity=-leaf["capacity"] - 1)}))
    write(it, n, "unreachable-node-added", dict(tree, nodes=nodes + [leaf]))
    write(it, n, "over-budget-type", with_node({li: {"type": "over_budget"}}))
    other = min((q for q in range(4096) if q != k), key=lambda q: rank("other", it["source"], k, q))
    write(it, n, "nodes-of-another-context", dict(tree, context=other, missing=table[other]["missing"], occupied=table[other]["occupied"], path=table[other]["path"]), expect_k=other)
    mi, oc = table[k]["missing"], table[k]["occupied"]
    head = dict(missing=mi[1:], occupied=sorted(oc + mi[:1])) if mi else dict(missing=oc[:1], occupied=oc[1:])
    write(it, n, "boundary-state-moved", dict(tree, **head))
    write(it, n, "mirror-context-boundary", dict(tree, missing=oc, occupied=mi))
    write(it, n, "header-budget-65", dict(tree, budget=65))
    write(it, n, "budget-65-weaker-statement", dict(tree, budget=65), budget=65)
    write(it, n, "status-open", dict(tree, status="capped"))
    flip = bytearray(raw)
    flip[len(raw) // 2] ^= 1
    write(it, n, "one-bit-of-the-file-flipped", None, raw=bytes(flip))
    write(it, n, "file-truncated", None, raw=raw[:-9])
    write(it, n, "duplicate-key", None, raw=gzip.compress(gzip.decompress(raw).replace(b'"root":0', b'"root":0,"root":0', 1), 1))
for budget, l in lists.items():
    with open(OUT / f"list-controls-{budget}.tsv", "w") as f:
        for k, p, _ in l:
            f.write(f"{k}\t{p}\n")
(OUT / "controls-made.json").write_text(json.dumps(dict(files=sum(made.values()), made=made, skipped=skipped, single_changes=stats, full_trees=len(full),
                                                        families={str(p): f for l in lists.values() for _, p, f in l}), indent=1) + "\n")
print(json.dumps(dict(files=sum(made.values()), made=made, skipped=skipped, single_changes=stats), indent=1))
