"""List every stored tree: the bundle, the pilots and the trees inside all ZIPs of both stores (the ZIP members are unpacked into WORK/data/all/<store>).
Every file is compared with the SHA-256 of its receipt before it is listed.  Usage: list_all.py WORK BUNDLE_RUNS ADDITIONAL_ZIPS RETAINED_ZIPS"""
import hashlib, json, sys, zipfile
from pathlib import Path
W, RUNS, ADD, RET = map(Path, sys.argv[1:5])
sha = lambda b: hashlib.sha256(b).hexdigest()
out, bad = [], 0
for f in sorted((W / "inputs/Lean groups").glob("*.json")):
    for e in json.loads(f.read_bytes())["contexts"]:
        p = RUNS / f"ctx-{e['ctx']}-b64.json.gz"
        r = json.loads((RUNS / f"ctx-{e['ctx']}-b64.result.json").read_bytes())
        bad += sha(p.read_bytes()) != e["tree_sha256"]
        out.append(("bundle", e["ctx"], str(p), e["leaves"], e["depth"], r["nodes"], r["replay"]["minimum_margin"], e["tree_sha256"]))
for e in json.loads((W / "inputs/Pilot groups/Contexts0122To0840.json").read_bytes())["contexts"]:
    p = W / f"inputs/pilot-trees/ctx-{e['ctx']}-b64.json.gz"
    r = json.loads((W / f"inputs/pilot-trees/ctx-{e['ctx']}-b64.result.json").read_bytes())
    bad += sha(p.read_bytes()) != e["tree_sha256"]
    out.append(("pilot", e["ctx"], str(p), e["leaves"], e["depth"], r["nodes"], r["replay"]["minimum_margin"], e["tree_sha256"]))
for store, folder in (("additional", ADD), ("retained", RET)):
    d = W / "data/all" / store
    d.mkdir(parents=True, exist_ok=True)
    for f in sorted(folder.glob("Context*.zip")):
        k = int(f.stem[7:])
        with zipfile.ZipFile(f) as z:
            t, r, v = z.read(f"ctx-{k}-b64.json.gz"), json.loads(z.read(f"ctx-{k}-b64.result.json")), json.loads(z.read("verification.json"))
        e = v["context"]
        bad += sha(t) != e["tree_sha256"] or e["ctx"] != k
        (d / f"ctx-{k}-b64.json.gz").write_bytes(t)
        out.append((store, k, str(d / f"ctx-{k}-b64.json.gz"), e["leaves"], e["depth"], r["nodes"], r["replay"]["minimum_margin"], e["tree_sha256"]))
(W / "out/all-items.json").write_text(json.dumps(out) + "\n")
(W / "out/list-all.tsv").write_text("".join(f"{k}\t{p}\n" for _, k, p, *_ in out))
print(len(out), "trees,", len({o[1] for o in out}), "contexts,", sum(o[3] for o in out), "leaves,", bad, "hash mismatches")
