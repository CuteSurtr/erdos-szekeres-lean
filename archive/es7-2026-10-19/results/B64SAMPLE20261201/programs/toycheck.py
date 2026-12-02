"""Brute-force test of both tree checkers on small random instances written in the full file format.
Seven states (free in context 0) carry 3 to 8 random rows; the other rows of the catalog are copies of the first one, the other states occur in no row.
For every instance the truth (is there a solution with at most B ones?) is found by trying all 2^7 vectors.  Trees are built at random (with small searched
certificates) and then damaged at random; whenever a checker accepts a tree, the instance must have no solution, and the two programs must give the same verdict.
Usage: toycheck.py WORK N_INSTANCES OUT.json"""
import gzip, json, random, subprocess, sys, tempfile
from itertools import product
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import treecheck as A

W, count, OUTFILE = Path(sys.argv[1]), int(sys.argv[2]), Path(sys.argv[3])
table, _ = A.load_contexts(W / "inputs/contexts.jsonl")
row0 = table[0]
TOY = [i for i in range(252) if i not in row0["missing"] and i not in row0["occupied"]][:7]
rnd = random.Random(20261201)
stat = dict(instances=0, infeasible=0, trees=0, accepted=0, accepted_damaged=0, rejected=0, rejected_though_no_solution=0, wrong=0, verdicts_differ=0, lines_differ=0)


def truth(rows, B):
    return any(sum(v) <= B and all(sum(v[TOY.index(i)] for i in s) >= d for s, d in rows) for v in product((0, 1), repeat=7))


def make_leaf(rows, B, m, o):
    best = None
    for _ in range(14):
        ws = [[r, rnd.randint(1, 3)] for r in range(len(rows)) if rnd.random() < 0.6]
        leaf = {"type": "weighted", "capacity": rnd.randint(0, 4), "weights": ws}
        try:
            mg = A.leaf_margins(FULL, B, m, o, leaf)[4]
        except A.Bad:
            return leaf
        if best is None or mg > best[0]:
            best = (mg, leaf)
        if mg > 0:
            break
    return best[1]


def build(rows, B):
    nodes = []

    def rec(m, o, depth):
        i = len(nodes)
        nodes.append(None)
        leaf = make_leaf(rows, B, m, o)
        try:
            ok = A.leaf_margins(FULL, B, m, o, leaf)[4] > 0
        except A.Bad:
            ok = False
        free = [v for v in TOY if v not in m and v not in o]
        if ok or depth == 4 or not free:
            nodes[i] = leaf
        else:
            v = rnd.choice(free)
            z = rec(m, o | {v}, depth + 1)
            n = rec(m | {v}, o, depth + 1)
            nodes[i] = {"type": "branch", "vertex": v, "zero": z, "one": n}
        return i
    rec(frozenset(row0["missing"]), frozenset(row0["occupied"]), 0)
    return nodes


def damage(nodes):
    nodes = json.loads(json.dumps(nodes))
    i = rnd.randrange(len(nodes))
    x = nodes[i]
    if x["type"] == "branch":
        c = rnd.randrange(4)
        if c == 0:
            x["vertex"] = rnd.choice(TOY)
        elif c == 1:
            x["zero"], x["one"] = x["one"], x["zero"]
        elif c == 2:
            x["one"] = rnd.randrange(len(nodes))
        else:
            nodes[i] = {"type": "weighted", "capacity": rnd.randint(0, 3), "weights": [[rnd.randrange(6), rnd.randint(0, 4)]]}
    else:
        c = rnd.randrange(4)
        if c == 0:
            x["capacity"] = max(0, x["capacity"] + rnd.choice((-1, 1)))
        elif c == 1 and x["weights"]:
            e = rnd.choice(x["weights"])
            e[1] = max(0, e[1] + rnd.choice((-1, 1, 5)))
        elif c == 2 and x["weights"]:
            x["weights"].remove(rnd.choice(x["weights"]))
        else:
            x["weights"] = x["weights"] + [[6, 1]]
    return nodes


with tempfile.TemporaryDirectory(dir=W / "data") as tmp:
    tmp = Path(tmp)
    for inst in range(count):
        m = rnd.randint(3, 8)
        rows = []
        for _ in range(m):
            s = sorted(rnd.sample(TOY, rnd.randint(2, 5)))
            rows.append((s, rnd.randint(1, len(s))))
        B = rnd.randint(1, 5)
        cat = dict(states=[0] * 252, constraints=[dict(support=s, rhs=d) for s, d in rows] + [dict(support=rows[0][0], rhs=rows[0][1]) for _ in range(2685 - m)]
                   + [dict(support=rows[0][0], rhs=rows[0][1], kind="x", derivation_row=r) for r in range(2685, 3131)])
        (tmp / "cat.json").write_text(json.dumps(cat))
        FULL = A.load_catalog(tmp / "cat.json")
        solvable = truth(rows, B)
        base = build(rows, B)
        variants = [base] + [damage(base) for _ in range(6)]
        paths = []
        for j, nodes in enumerate(variants):
            t = dict(context=0, budget=B, missing=row0["missing"], occupied=row0["occupied"], path=row0["path"], status="closed", root=0, nodes=nodes)
            p = tmp / f"{j}.json.gz"
            p.write_bytes(gzip.compress(json.dumps(t).encode(), 1))
            paths.append(p)
        (tmp / "list").write_text("".join(f"0\t{p}\n" for p in paths))
        b = subprocess.run([W / "out/treecheck", tmp / "cat.json", W / "inputs/contexts.jsonl", str(B), tmp / "list"], capture_output=True, text=True).stdout.splitlines()
        stat["instances"] += 1
        stat["infeasible"] += not solvable
        for j, p in enumerate(paths):
            try:
                r = A.check_file(p, 0, table, FULL, B)
                a = "\t".join(map(str, ["0", "ACCEPTED", *(r[c] for c in A.COLUMNS)]))
            except A.Bad as e:
                a = f"0\tREJECTED\t{e}"
            va, vb = a.split("\t")[1], b[j].split("\t")[1]
            stat["trees"] += 1
            stat["verdicts_differ"] += va != vb
            stat["lines_differ"] += va == "ACCEPTED" and a != b[j]
            if "ACCEPTED" in (va, vb):
                stat["accepted"] += 1
                stat["accepted_damaged"] += j > 0
                stat["wrong"] += solvable
            else:
                stat["rejected"] += 1
                stat["rejected_though_no_solution"] += not solvable
OUTFILE.write_text(json.dumps(stat, indent=1) + "\n")
print(json.dumps(stat, indent=1))
