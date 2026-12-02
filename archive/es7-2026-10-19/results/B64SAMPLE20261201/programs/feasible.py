"""Control with true solutions: 0/1 vectors that satisfy all 3,131 rows but have B > 64 ones.  At budget B such a vector is a solution, so no certificate can exist;
the leaf whose box contains the vector must therefore fail at budget B (all three margins <= 0), although it passes at budget 64.
Vectors: for every sampled tree two random ones that fit its context (seeded), and the public vectors with 71 and 72 ones and their images under the catalog symmetries,
where a stored tree of their context is at hand (contexts 2886 and 2513; both outside the random sample).
Usage: feasible.py WORK OUT.json"""
import gzip, hashlib, json, random, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import treecheck as A

W, OUTFILE = Path(sys.argv[1]), Path(sys.argv[2])
rows = A.load_catalog(W / "inputs/balanced-v2-source.json")
table, _ = A.load_contexts(W / "inputs/contexts.jsonl")
by_state = [[] for _ in range(252)]
for r, (s, _, d) in enumerate(rows):
    for i in s:
        by_state[i].append(r)
problems, records = [], []


def satisfies(h):
    return all(sum(h[i] for i in s) >= d for s, _, d in rows)


def random_vector(k, rnd):
    h = [1] * 252
    for i in table[k]["occupied"]:
        h[i] = 0
    left = [sum(h[i] for i in s) - d for s, _, d in rows]
    if min(left) < 0:
        return None
    order = [i for i in range(252) if i not in table[k]["missing"] and i not in table[k]["occupied"]]
    rnd.shuffle(order)
    for i in order:
        if all(left[r] > 0 for r in by_state[i]):
            h[i] = 0
            for r in by_state[i]:
                left[r] -= 1
    return h


def leaf_of(tree, k, h):
    i, m, o = 0, frozenset(table[k]["missing"]), frozenset(table[k]["occupied"])
    while tree["nodes"][i]["type"] == "branch":
        x = tree["nodes"][i]
        v = x["vertex"]
        i, m, o = (x["one"], m | {v}, o) if h[v] else (x["zero"], m, o | {v})
    return i, m, o


def control(tree, k, h, what):
    B = sum(h)
    if not (satisfies(h) and all(h[i] == 1 for i in table[k]["missing"]) and all(h[i] == 0 for i in table[k]["occupied"])):
        problems.append(f"{what}: not a solution that fits context {k}")
        return
    i, m, o = leaf_of(tree, k, h)
    at = {b: A.leaf_margins(rows, b, m, o, tree["nodes"][i])[4:] for b in (64, B)}
    if not at[64][0] > 0:
        problems.append(f"{what}: leaf of context {k} fails at 64")
    if not all(x <= 0 for x in at[B]):
        problems.append(f"{what}: leaf of context {k} passes at budget {B} although a solution with {B} ones lies in it")
    fails_from = next(b for b in range(64, B + 1) if A.leaf_margins(rows, b, m, o, tree["nodes"][i])[6] <= 0)
    records.append(dict(what=what, context=k, ones=B, leaf=i, margins_at_64=at[64], margins_at_ones=at[B], first_budget_at_which_the_capacity_free_form_fails=fails_from))


load = lambda p: json.loads(gzip.decompress(Path(p).read_bytes()))
seen = none = 0
for it in json.loads((W / "out/items.json").read_bytes()):
    tree, k = load(it["path"]), it["ctx"]
    for j in range(2):
        rnd = random.Random(int(hashlib.sha256(f"b64sample-2026-12-01:feasible:{it['source']}:{k}:{j}".encode()).hexdigest(), 16))
        h = random_vector(k, rnd)
        if h is None:
            none += 1
            continue
        seen += 1
        control(tree, k, h, "random")
src = json.loads((W / "inputs/balanced-v2-source.json").read_bytes())
st = [tuple(x) for x in src["states"]]
ix = {s: i for i, s in enumerate(st)}
T = [ix[tuple(sum(v >= j for v in s) for j in range(1, 6))] for s in st]
C = [ix[tuple(5 - v for v in reversed(s))] for s in st]
vectors = {72: set(json.loads((W / "inputs/public-witnesses.json").read_bytes())["balanced_v2_72_hole_witness"])}
for l in (W / "inputs/public-witness_solutions.jsonl").read_text().splitlines():
    d = json.loads(l)
    v = next(x for x in d.values() if isinstance(x, list))
    vectors.setdefault(d["holes"], {i for i in range(252) if v[i]} if len(v) == 252 else set(v))
public = 0
for B, H in vectors.items():
    for name, p in (("identity", list(range(252))), ("T", T), ("C", C), ("TC", [C[T[i]] for i in range(252)])):
        g = [0] * 252
        for i in H:
            g[p[i]] = 1
        ks = [k for k in range(4096) if all(g[i] for i in table[k]["missing"]) and not any(g[i] for i in table[k]["occupied"])]
        if len(ks) != 1:
            problems.append("vector not in exactly one context")
        f = W / f"data/bundle/ctx-{ks[0]}-b64.json.gz"
        if f.is_file():
            tree = load(f)
            row = table[ks[0]]
            if tree["context"] != ks[0] or tree["missing"] != row["missing"] or tree["occupied"] != row["occupied"]:
                problems.append("tree header")
            public += 1
            control(tree, ks[0], g, f"public vector with {B} ones, image under {name}")
out = dict(random_vectors=seen, random_none=none, public_images_tested=public, problems=problems,
           ones_min=min(r["ones"] for r in records), ones_max=max(r["ones"] for r in records),
           public=[r for r in records if r["what"] != "random"],
           first_failing_budget=dict(min=min(r["first_budget_at_which_the_capacity_free_form_fails"] for r in records), max=max(r["first_budget_at_which_the_capacity_free_form_fails"] for r in records)))
OUTFILE.write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
