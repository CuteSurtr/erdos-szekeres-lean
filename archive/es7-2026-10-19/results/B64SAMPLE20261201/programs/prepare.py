"""Compare the stored trees and results of the sample with the receipts by SHA-256, and write the work list of the tree checkers.
Usage: prepare.py WORK        (reads WORK/inputs, WORK/data, WORK/out/sample.json; writes WORK/out/items.json, WORK/out/list-*.tsv)"""
import hashlib, json, sys, zipfile
from pathlib import Path

W = Path(sys.argv[1])
INP, OUT = W / "inputs", W / "out"
sha = lambda b: hashlib.sha256(b).hexdigest()
PINS = {"catalog_sha256": "acaf6323a2539be869304f42263f80a87db95be1b998e41638dba9bca4d63d72",
        "checker_sha256": "894d116d90abc27ad351e6a20bc8f40b7ba3795afa6092ef6444dfc3d8616259",
        "catalog_object_sha256": "364e847f59f0ce04b4d55ac19e3191d879902a36a3c1d6d1a2763870bb5bbdba"}
TABLE = "c16cc3da2171b3baf867bfdb968d81b920a48b90ff60fa0e41810d43f06aec6b"
AX = ["Classical.choice", "Lean.ofReduceBool", "Lean.trustCompiler", "Quot.sound", "propext"]
problems, checks = [], {}


def test(ok, name, what=""):
    checks[name] = checks.get(name, 0) + 1
    if not ok:
        problems.append(f"{name}: {what}")


s = json.loads((OUT / "sample.json").read_bytes())
test(sha((INP / "balanced-v2-source.json").read_bytes()) == PINS["catalog_sha256"], "catalog file = pin of the receipts")
test(sha((INP / "OmissionReplay.lean").read_bytes()) == PINS["checker_sha256"], "checker source = pin of the receipts")
test(sha((INP / "contexts.jsonl").read_bytes()) == TABLE, "context table = pin of the receipts")
test((INP / "bundle-SHA256SUMS").read_bytes() == (INP / "public-bundle-SHA256SUMS").read_bytes(), "bundle list = public bundle list")
sums = {n: h for h, n in (l.split("  ", 1) for l in (INP / "bundle-SHA256SUMS").read_text().splitlines())}
table = [json.loads(l) for l in (INP / "contexts.jsonl").read_bytes().splitlines()]
# the three text files of the partition receipt, rebuilt from the table (heap numbering of the splits: children 2i+1 and 2i+2)
split = {}
for k, row in enumerate(table):
    node = 0
    for v, bit in row["path"]:
        split.setdefault(node, v)
        node = 2 * node + 1 + bit
part = json.loads((INP / "Verified historical partition.json").read_bytes())
lines = lambda xs: sha("".join(f"{x}\n" for x in xs).encode())
bits = lambda xs: sum(1 << i for i in xs)
test(lines(split[i] for i in range(4095)) == part["data_sha256"]["split-vertices.txt"], "split list rebuilt from the table = partition receipt")
test(lines(bits(r["missing"]) for r in table) == part["data_sha256"]["missing.txt"], "missing masks rebuilt from the table = partition receipt")
test(lines(bits(r["occupied"]) for r in table) == part["data_sha256"]["occupied.txt"], "occupied masks rebuilt from the table = partition receipt")
test(part["context_table_sha256"] == TABLE and all(sha((INP / f"{n}.lean").read_bytes()) == h for n, h in part["source_sha256"].items()), "partition sources and table = partition receipt")
public_leaves = {}
for l in (INP / "public-export-full.err").read_text().splitlines():
    a = l.split()
    public_leaves[int(a[2].rstrip(":"))] = int(a[3])
receipts = {}
for f in (INP / "Lean groups").glob("*.json"):
    r = json.loads(f.read_bytes())
    for e in r["contexts"]:
        receipts[e["ctx"]] = (r, e)
pilot = json.loads((INP / "Pilot groups/Contexts0122To0840.json").read_bytes())
items = []


def add(stratum, k, label, tree, result, entry, inputs, axioms, extra=None):
    row = table[k]
    tb, rb = tree.read_bytes(), result.read_bytes()
    test(sha(tb) == entry["tree_sha256"], "tree SHA-256 = receipt", f"{label} {k}")
    test(sha(rb) == entry["result_sha256"], "result SHA-256 = receipt", f"{label} {k}")
    test(entry["ctx"] == k and entry["missing"] == row["missing"] and entry["occupied"] == row["occupied"], "boundary in the receipt = table", f"{label} {k}")
    test(entry["theorem"] == f"Budget64Local.context{k}", "theorem name in the receipt", f"{label} {k}")
    test({n: inputs[n] for n in PINS} == PINS and len(inputs) == 3, "input pins in the receipt", f"{label} {k}")
    test(axioms.get(entry["theorem"]) == AX, "axiom list in the receipt = the five axioms with native evaluation", f"{label} {k}")
    r = json.loads(rb)
    test(r["ctx"] == k and r["budget"] == 64 and r["status"] == "closed" and r["missing"] == row["missing"] and r["occupied"] == row["occupied"],
         "header of the result = table", f"{label} {k}")
    test(r["pending"] == 0 and r["over_budget"] == 0 and r["weighted"] == r["leaves"] and r["nodes"] == r["expanded"] == 2 * r["leaves"] - 1 and r["replay"]["ok"] is True
         and r["replay"]["leaves_checked"] == r["leaves"] == entry["leaves"], "counts inside the result and the receipt", f"{label} {k}")
    test(r["rules"]["catalog_sha256"] == PINS["catalog_sha256"], "catalog pin in the result", f"{label} {k}")
    test(r["b63_record_nodes"] == row["nodes"] and r["b63_record_leaves"] == row["leaves"], "budget-63 counts in the result = table", f"{label} {k}")
    if extra:
        for name, ok in extra.items():
            test(ok, name, f"{label} {k}")
    items.append(dict(stratum=stratum, ctx=k, source=label, path=str(tree), tree_sha256=sha(tb), result_sha256=sha(rb), nodes=r["nodes"], leaves=entry["leaves"], depth=entry["depth"],
                      min1=r["replay"]["minimum_margin"], bytes=len(tb), public_leaves=public_leaves[k]))


def bundle(stratum, k):
    g, e = receipts[k]
    d = W / "data/bundle"
    t, r = d / f"ctx-{k}-b64.json.gz", d / f"ctx-{k}-b64.result.json"
    add(stratum, k, "bundle", t, r, e, g["inputs"], g["axioms"], {
        "tree SHA-256 = bundle list (public)": sums[f"runs/{t.name}"] == sha(t.read_bytes()),
        "result SHA-256 = bundle list (public)": sums[f"runs/{r.name}"] == sha(r.read_bytes()),
        "leaves = leaves exported for the public 310 check": public_leaves[k] == e["leaves"]})


def zipped(stratum, k, store):
    f = W / "data" / store / f"Context{k:04d}.zip"
    d = W / "data/unzipped" / store
    d.mkdir(parents=True, exist_ok=True)
    names = [f"ctx-{k}-b64.json.gz", f"ctx-{k}-b64.result.json", "verification.json"]
    with zipfile.ZipFile(f) as z:
        test(sorted(z.namelist()) == sorted(names), "ZIP member names", f"{store} {k}")
        test(z.testzip() is None, "ZIP CRC", f"{store} {k}")
        for n in names[:2]:
            (d / n).write_bytes(z.read(n))
        v = json.loads(z.read(names[2]))
    test(v["table_sha256"] == TABLE, "table pin in the ZIP receipt", f"{store} {k}")
    test(v["imported"].get(f"Budget64Recovered{k}.excludes_recorded") == AX and len(v["imported"]) == 2, "second Lean import recorded in the ZIP receipt", f"{store} {k}")
    add(stratum, k, store, d / names[0], d / names[1], v["context"], v["inputs"], v["imported"])
    items[-1]["source_sha256"] = v["source_sha256"]


for k in s["bundle"]:
    bundle("bundle", k)
for k in s["recomputed"]:
    for store in s["recomputed_stores"][str(k)]:
        zipped("recomputed", k, store)
for k in s["pilots"]:
    e = next(e for e in pilot["contexts"] if e["ctx"] == k)
    d = INP / "pilot-trees"
    add("pilots", k, "pilot", d / f"ctx-{k}-b64.json.gz", d / f"ctx-{k}-b64.result.json", e, pilot["inputs"], pilot["axioms"])
test(pilot["independent_import"] is True, "second Lean import recorded for the pilots")
for k in s["covering"]:
    bundle("covering", k)
zipped("reflected-direct", 641, "additional")
(OUT / "items.json").write_text(json.dumps(items, indent=1) + "\n")
for stratum in ("bundle", "recomputed", "pilots", "covering", "reflected-direct"):
    with open(OUT / f"list-{stratum}.tsv", "w") as f:
        for i in items:
            if i["stratum"] == stratum:
                f.write(f"{i['ctx']}\t{i['path']}\n")
(OUT / "prepare.json").write_text(json.dumps(dict(items=len(items), checks=checks, problems=problems), indent=1) + "\n")
print(len(items), "trees;", sum(i["leaves"] for i in items), "leaves;", sum(checks.values()), "comparisons;", len(problems), "problems")
for n, c in checks.items():
    print(f"{c:6d}  {n}")
for x in problems[:20]:
    print("PROBLEM", x)
