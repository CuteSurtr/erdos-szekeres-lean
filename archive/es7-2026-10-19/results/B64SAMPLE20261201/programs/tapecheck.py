"""Program C: rebuild the Lean source text of the receipts from the stored trees, compare its SHA-256 with the receipts, then decode the
tapes back out of that text and run the rule of the Lean checker (OmissionReplay.run and OmissionReplay.leaf) on them in exact integers.
The rendering repeats the format of the original generator, so the hash comparison is a reproduction and not an independent check;
the decoding and the arithmetic (packed columns of 22 bits, natural-number subtraction) are written from the Lean source only.
Nothing here is run in Lean.  Usage: tapecheck.py WORK OUT.json"""
import gzip, hashlib, json, re, sys
from pathlib import Path

W, OUTFILE = Path(sys.argv[1]), Path(sys.argv[2])
INP = W / "inputs"
N, BITS, BUDGET = 252, 22, 64
sha = lambda b: hashlib.sha256(b).hexdigest()
cat = json.loads((INP / "balanced-v2-source.json").read_bytes())["constraints"]
SUPPORT = [c["support"] for c in cat]
DEMAND = [c["rhs"] for c in cat]
MASK = [sum(1 << i for i in s) for s in SUPPORT]
CODE = [sum(1 << (BITS * i) for i in s) for s in SUPPORT]     # rowCode (2^22) (support r)
TABLE = [json.loads(l) for l in (INP / "contexts.jsonl").read_bytes().splitlines()]
PAIRS = [(sum(1 << v for v in r["missing"]), sum(1 << v for v in r["occupied"])) for r in TABLE]


# ---- rendering (the format of the original generator)
def tokens_of(tree, k):
    out = []

    def visit(i, miss):
        x = tree["nodes"][i]
        if x["type"] == "branch":
            out.append(2 * x["vertex"] + 1)
            return 1 + max(visit(x["zero"], miss), visit(x["one"], miss | 1 << x["vertex"]))
        ps = [4096 * w + r for r, w in x["weights"] if w and DEMAND[r] > (MASK[r] & miss).bit_count()]
        out.extend([2 * x["capacity"], len(ps)])
        out.extend(ps)
        return 1
    return out, visit(0, PAIRS[k][0])


def declaration(tree, k):
    t, depth = tokens_of(tree, k)
    miss, occ = PAIRS[k]
    words = ",\n".join(hex(sum(v << 48 * j for j, v in enumerate(t[a:a + 64]))) for a in range(0, len(t), 64))
    return (f"private def tape{k} : Tape := ⟨{len(t)}, #[\n{words}]⟩\n"
            f"theorem context{k} : Excluded support demand 64 (maskSet 252 {miss}) (maskSet 252 {occ}) :=\n"
            f"  run_sound tape{k} 22 support code demand 64 code_correct {depth} 0 {miss} {occ} {len(t)} (by native_decide)\n"
            f"#print axioms context{k}\n")


HEAD = ("import ErdosSzekeres.OmissionReplay\nimport BalancedCover62Proof.Catalog\nnamespace Budget64Local\n"
        "open ErdosSzekeres.OmissionReplay OmissionBalancedCover62\nset_option maxRecDepth 200000\nset_option maxHeartbeats 0\n")
HEAD2 = ("import OriginalBudget64\nnamespace Budget64Local\nopen ErdosSzekeres.OmissionReplay OmissionBalancedCover62\n"
         "set_option maxRecDepth 200000\nset_option maxHeartbeats 0\n")


def group_text(ids, trees):
    return HEAD + "\n".join(declaration(trees[k], k) for k in ids) + "\nend Budget64Local\n"


def recovered_text(k, tree):
    m, (miss, occ) = f"Budget64Recovered{k}", PAIRS[k]
    return (HEAD2 + declaration(tree, k) + "end Budget64Local\n" + f"namespace {m}\nopen ErdosSzekeres.OmissionReplay OmissionBalancedCover62\n"
            f"theorem excludes_recorded (p : Nat × Nat) (h : OriginalBudget64.recorded[{k}]? = some p) :\n"
            "    Excluded support demand 64 (maskSet 252 p.1) (maskSet 252 p.2) := by\n"
            f"  have idx : OriginalBudget64.recorded[{k}]? = some ({miss}, {occ}) := by native_decide\n"
            "  rw [idx] at h\n  cases h\n"
            f"  exact Budget64Local.context{k}\nend {m}\n#print axioms {m}.excludes_recorded\n")


# ---- decoding, from the text alone
BLOCK = re.compile(r"private def tape(\d+) : Tape := ⟨(\d+), #\[\n((?:0x[0-9a-f]+,\n)*0x[0-9a-f]+)\]⟩\n"
                   r"theorem context(\d+) : Excluded support demand (\d+) \(maskSet 252 (\d+)\) \(maskSet 252 (\d+)\) :=\n"
                   r"  run_sound tape(\d+) (\d+) support code demand (\d+) code_correct (\d+) (\d+) (\d+) (\d+) (\d+) \(by native_decide\)\n"
                   r"#print axioms context(\d+)\n")


def blocks(text):
    """All tape declarations, in order; everything else in the text must be one of the fixed headers or footers."""
    found = list(BLOCK.finditer(text))
    rest = BLOCK.sub("@", text)
    return found, rest


def run_block(m):
    k, words, hexes = int(m[1]), int(m[2]), m[3]
    if not (int(m[4]) == int(m[8]) == int(m[16]) == k and int(m[5]) == int(m[10]) == BUDGET and int(m[9]) == BITS and int(m[12]) == 0):
        raise ValueError("statement")
    miss, occ = int(m[6]), int(m[7])
    if (int(m[13]), int(m[14])) != (miss, occ) or (miss, occ) != PAIRS[k]:
        raise ValueError("the masks of the statement are not those of the table")
    fuel, after = int(m[11]), int(m[15])
    cells = [int(h, 16) >> 48 * j & (1 << 48) - 1 for h in hexes.split(",\n") for j in range(64)]
    stat = dict(leaves=0, min2=None, wmax=0, deepest=0)
    low = (1 << BITS) - 1

    def leaf(miss, occ, capacity, entries):
        packed = demand = weights = 0
        for r, w in entries:
            packed += w * CODE[r]
            demand += w * DEMAND[r]
            weights += w
        cost, x = 0, packed
        for i in range(N):
            a = x & low
            x >>= BITS
            if miss >> i & 1:
                cost += a
            elif not occ >> i & 1 and a > capacity:
                cost += a - capacity
        rhs = capacity * max(0, BUDGET - miss.bit_count()) + cost
        stat["leaves"] += 1
        stat["wmax"] = max(stat["wmax"], weights)
        margin = demand - rhs
        stat["min2"] = margin if stat["min2"] is None else min(stat["min2"], margin)
        return weights < 1 << BITS and rhs < demand

    def run(depth, pos, miss, occ, level):
        if depth == 0 or pos >= words:
            return None
        stat["deepest"] = max(stat["deepest"], level)
        tag = cells[pos]
        if tag % 2 == 1:
            v = tag // 2
            if v >= N:
                return None
            middle = run(depth - 1, pos + 1, miss, occ | 1 << v, level + 1)
            return None if middle is None else run(depth - 1, middle, miss | 1 << v, occ, level + 1)
        n = cells[pos + 1]
        end = pos + 2 + n
        if end > words:
            return None
        entries = [(x % 4096, x // 4096) for x in cells[pos + 2:end]]
        entries = [(r, w) for r, w in entries if r < len(DEMAND)]
        return end if leaf(miss, occ, tag // 2, entries) else None
    got = run(fuel, 0, miss, occ, 1)
    stat.update(ctx=k, accepted=got == after == words, words=words, fuel=fuel)
    return stat


def load(path):
    return json.loads(gzip.decompress(path.read_bytes()))


def main():
    sample = json.loads((W / "out/sample.json").read_bytes())
    groups = {}
    for f in sorted((INP / "Lean groups").glob("*.json")):
        r = json.loads(f.read_bytes())
        for e in r["contexts"]:
            groups[e["ctx"]] = (f.stem, r)
    B = W / "data/bundle"
    modules, results, problems = [], [], []

    def module(name, text, expected, kind, rest_expected, ids):
        ok = sha(text.encode()) == expected
        found, rest = blocks(text)
        if [int(m[1]) for m in found] != ids or rest != rest_expected:
            problems.append(f"{name}: unexpected text around the tapes")
        st = [run_block(m) for m in found]
        modules.append(dict(module=name, kind=kind, contexts=ids, source_sha256=sha(text.encode()), equals_receipt=ok, characters=len(text)))
        if not ok:
            problems.append(f"{name}: source hash differs from the receipt")
        for s in st:
            s.update(module=name, kind=kind)
            if not s["accepted"]:
                problems.append(f"{name}: tape {s['ctx']} refused")
            results.append(s)
        print(name, "hash equal" if ok else "HASH DIFFERS", [(s["ctx"], s["leaves"], s["min2"], s["accepted"]) for s in st], flush=True)

    done = set()
    for k in sample["bundle"]:
        name, r = groups[k]
        if name in done:
            continue
        done.add(name)
        ids = [e["ctx"] for e in r["contexts"]]
        trees = {i: load(B / f"ctx-{i}-b64.json.gz") for i in ids}
        module(name, group_text(ids, trees), r["source_sha256"], "bundle group", HEAD + "\n".join(["@"] * len(ids)) + "\nend Budget64Local\n", ids)
    p = json.loads((INP / "Pilot groups/Contexts0122To0840.json").read_bytes())
    ids = [e["ctx"] for e in p["contexts"]]
    module("Contexts0122To0840", group_text(ids, {i: load(INP / f"pilot-trees/ctx-{i}-b64.json.gz") for i in ids}), p["source_sha256"], "pilots",
           HEAD + "@\n@\nend Budget64Local\n", ids)
    for it in json.loads((W / "out/items.json").read_bytes()):
        if it["source"] in ("additional", "retained"):
            k = it["ctx"]
            text = recovered_text(k, load(Path(it["path"])))
            module(f"Budget64Recovered{k} ({it['source']})", text, it["source_sha256"], "recomputed", recovered_text(k, {"nodes": [{"type": "weighted", "capacity": 0, "weights": []}]})
                   .replace(declaration({"nodes": [{"type": "weighted", "capacity": 0, "weights": []}]}, k), "@"), [k])
    ref = json.loads((INP / "Catalog symmetries/Reflected context verification.json").read_bytes())
    cov = ref["original_contexts"]
    if cov != sample["covering"] or cov != sorted(cov):
        problems.append("covering list")
    for a in range(0, len(cov), 4):
        ids = cov[a:a + 4]
        module(f"SymmetryWitnesses{a // 4}", group_text(ids, {i: load(B / f"ctx-{i}-b64.json.gz") for i in ids}), ref["original_group_source_sha256"][f"SymmetryWitnesses{a // 4}"],
               "covering", HEAD + "\n".join(["@"] * len(ids)) + "\nend Budget64Local\n", ids)
    if len(ref["original_group_source_sha256"]) != (len(cov) + 3) // 4:
        problems.append("number of witness modules")
    OUTFILE.write_text(json.dumps(dict(modules=modules, tapes=results, problems=problems), indent=1) + "\n")
    print(len(modules), "modules,", sum(m["equals_receipt"] for m in modules), "hashes equal,", len(results), "tapes,", sum(r["accepted"] for r in results), "accepted,",
          sum(r["leaves"] for r in results), "leaves,", len(problems), "problems", flush=True)


if __name__ == "__main__":
    main()
