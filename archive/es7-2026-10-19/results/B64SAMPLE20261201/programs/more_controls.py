"""Controls on the other inputs: a weakened row catalog, a damaged context table, and damaged tapes (program C).
Usage: more_controls.py WORK OUT.json"""
import hashlib, json, subprocess, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import treecheck as A
W, OUTFILE = Path(sys.argv[1]), Path(sys.argv[2])
sys.argv = ["tapecheck.py", str(W), "/dev/null"]
import tapecheck as C

D = W / "data/more"
D.mkdir(parents=True, exist_ok=True)
CAT, CTX = W / "inputs/balanced-v2-source.json", W / "inputs/contexts.jsonl"
rows = A.load_catalog(CAT)
table, _ = A.load_contexts(CTX)
items = json.loads((W / "out/items.json").read_bytes())
rank = lambda *x: hashlib.sha256(":".join(map(str, ("b64sample-2026-12-01",) + x)).encode()).hexdigest()
pick = sorted(range(len(items)), key=lambda i: rank("more", items[i]["source"], items[i]["ctx"]))[:12]
res, problems = {}, []


def both(cat, ctx, k, path):
    """verdicts of the two programs through their command lines: ACCEPTED, REJECTED or REFUSED (input files refused)"""
    l = D / "list.tsv"
    l.write_text(f"{k}\t{path}\n")
    out = []
    for cmd in ([sys.executable, "-B", "-I", str(Path(__file__).resolve().parent / "treecheck.py")], [str(W / "out/treecheck")]):
        p = subprocess.run([*cmd, str(cat), str(ctx), "64", str(l)], capture_output=True, text=True)
        out.append(p.stdout.split("\t")[1].strip() if p.stdout else "REFUSED")
    return out


def count(family, verdicts, expected):
    r = res.setdefault(family, dict(files=0, as_expected=0))
    r["files"] += 1
    if verdicts == expected:
        r["as_expected"] += 1
    else:
        problems.append(f"{family}: {verdicts}")


base = json.loads(CAT.read_bytes())
lines = CTX.read_bytes().splitlines(keepends=True)
for n in pick:
    it = items[n]
    k, path = it["ctx"], it["path"]
    tree = C.load(Path(path))
    count("untouched inputs (must be accepted)", both(CAT, CTX, k, path), ["ACCEPTED", "ACCEPTED"])
    # leaf with the least margin
    stack, low = [(0, frozenset(table[k]["missing"]), frozenset(table[k]["occupied"]))], None
    while stack:
        i, m, o = stack.pop()
        x = tree["nodes"][i]
        if x["type"] == "branch":
            v = x["vertex"]
            stack += [(x["one"], m | {v}, o), (x["zero"], m, o | {v})]
        else:
            mg = A.leaf_margins(rows, 64, m, o, x)[5]
            if low is None or mg < low[0]:
                low = (mg, i, m, o)
    mg, li, m, o = low
    leaf = tree["nodes"][li]
    order = sorted(leaf["weights"], key=lambda e: rank("row", k, e[0]))

    def damaged(r, change):
        s, _, d = rows[r]
        s2, d2 = change(list(s), d)
        new = list(rows)
        new[r] = (tuple(s2), frozenset(s2), d2)
        return new, s2, d2
    for family, change in (("catalog: demand of one row lowered by 1", lambda s, d: (s, d - 1)), ("catalog: one state added to the support of one row", lambda s, d: (sorted(s + [extra]), d))):
        done = False
        for r, _ in order:
            if "added" in family:
                extra = next((i for i in sorted(range(252), key=lambda i: rank("state", k, r, i)) if i not in rows[r][1] and i not in m and i not in o), None)
                if extra is None:
                    continue
            elif rows[r][2] < 2:
                continue
            new, s2, d2 = damaged(r, change)
            if A.leaf_margins(new, 64, m, o, leaf)[5] <= 0:
                c = dict(base, constraints=list(base["constraints"]))
                c["constraints"][r] = dict(c["constraints"][r], support=s2, rhs=d2)
                f = D / "catalog.json"
                f.write_text(json.dumps(c))
                count(family, both(f, CTX, k, path), ["REJECTED", "REJECTED"])
                done = True
                break
        if not done:
            res.setdefault(family, dict(files=0, as_expected=0)).setdefault("skipped", 0)
            res[family]["skipped"] += 1
    # damaged context tables: the whole table is refused
    row = json.loads(lines[k])
    tests = {}
    bad = json.loads(lines[k])
    bad["path"][5][1] ^= 1
    tests["table: one side of a path flipped"] = lines[:k] + [json.dumps(bad).encode() + b"\n"] + lines[k + 1:]
    bad = json.loads(lines[k])
    bad["path"][5][0] = bad["path"][3][0]
    tests["table: one split state repeated"] = lines[:k] + [json.dumps(bad).encode() + b"\n"] + lines[k + 1:]
    bad = json.loads(lines[k])
    bad["missing"], bad["occupied"] = bad["occupied"], bad["missing"]
    tests["table: missing and occupied exchanged"] = lines[:k] + [json.dumps(bad).encode() + b"\n"] + lines[k + 1:]
    tests["table: one row removed"] = lines[:k] + lines[k + 1:]
    q = (k + 1) % 4096
    sw = list(lines)
    sw[k], sw[q] = sw[q], sw[k]
    tests["table: two rows exchanged"] = sw
    bad = json.loads(lines[k])
    unused = next(i for i in range(252) if i not in row["missing"] and i not in row["occupied"])
    old = bad["path"][0][0]
    bad["path"][0][0] = unused
    for name in ("missing", "occupied"):
        bad[name] = sorted(unused if v == old else v for v in bad[name])
    tests["table: first split state changed in one row"] = lines[:k] + [json.dumps(bad).encode() + b"\n"] + lines[k + 1:]
    for name, ls in tests.items():
        f = D / "contexts.jsonl"
        f.write_bytes(b"".join(ls))
        count(name, both(CAT, f, k, path), ["REFUSED", "REFUSED"])
    # damaged tapes
    good = C.declaration(tree, k)

    def tape(text):
        found, _ = C.blocks(text)
        if len(found) != 1:
            return False
        try:
            return C.run_block(found[0])["accepted"]
        except ValueError:
            return False
    count("tape: untouched (must be accepted)", tape(good), True)
    minus = next((a for a, e in enumerate(leaf["weights"]) if A.leaf_margins(rows, 64, m, o, dict(leaf, weights=[[r, w - (b == a)] for b, (r, w) in enumerate(leaf["weights"])]))[5] <= 0), None)
    if minus is not None:
        t2 = dict(tree, nodes=list(tree["nodes"]))
        t2["nodes"][li] = dict(leaf, weights=[[r, w - (b == minus)] for b, (r, w) in enumerate(leaf["weights"])])
        count("tape: one weight lowered by 1", tape(C.declaration(t2, k)), False)
    tokens, depth = C.tokens_of(tree, k)
    miss, occ = C.PAIRS[k]

    def render(tok, dep=depth, mi=miss, oc=occ, words=None, after=None, budget=64):
        ws = ",\n".join(hex(sum(v << 48 * j for j, v in enumerate(tok[a:a + 64]))) for a in range(0, len(tok), 64))
        words = len(tok) if words is None else words
        after = len(tok) if after is None else after
        return (f"private def tape{k} : Tape := ⟨{words}, #[\n{ws}]⟩\n"
                f"theorem context{k} : Excluded support demand {budget} (maskSet 252 {mi}) (maskSet 252 {oc}) :=\n"
                f"  run_sound tape{k} 22 support code demand {budget} code_correct {dep} 0 {mi} {oc} {after} (by native_decide)\n#print axioms context{k}\n")
    if render(tokens) != good:
        problems.append("rendering")
    # remove the first leaf of the tape
    pos = 0
    while tokens[pos] % 2 == 1:
        pos += 1
    end = pos + 2 + tokens[pos + 1]
    for name, text in {"tape: first leaf removed": render(tokens[:pos] + tokens[end:]), "tape: last cell removed": render(tokens[:-1]), "tape: number of cells lowered by 1": render(tokens, words=len(tokens) - 1),
                       "tape: final position raised by 1": render(tokens, after=len(tokens) + 1), "tape: depth lowered by 1": render(tokens, dep=depth - 1),
                       "tape: masks exchanged in the statement": render(tokens, mi=occ, oc=miss), "tape: one occupied state dropped from the statement": render(tokens, oc=occ & (occ - 1)),
                       "tape: budget 65 in the statement": render(tokens, budget=65), "tape: first split changed into a leaf tag": render([tokens[0] + 1] + tokens[1:])}.items():
        count(name, tape(text), False)
    cell = int(rank("cell", k), 16) % len(tokens)
    changed = render(tokens[:cell] + [tokens[cell] ^ 1] + tokens[cell + 1:])
    count("tape: one bit of one cell flipped, text hash unchanged", hashlib.sha256(changed.encode()).hexdigest() == hashlib.sha256(good.encode()).hexdigest(), False)
for f in D.iterdir():
    f.unlink()
D.rmdir()
out = dict(trees=len(pick), contexts=[items[n]["ctx"] for n in pick], families=res, controls=sum(r["files"] for r in res.values()), as_expected=sum(r["as_expected"] for r in res.values()), problems=problems)
OUTFILE.write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
