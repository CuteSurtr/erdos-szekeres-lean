"""Program E: recount, from the files alone, how many of the 4,096 contexts have a Lean receipt.
"Has a receipt" means: some stored JSON receipt names the theorem Budget64Local.context<k> (group receipt, pilot receipt, or verification.json inside a ZIP) or
Budget64Reflected.context<k> (receipt of the reflected contexts) for that k, with the boundaries of row k of the table and the recorded list of axioms.
It does not say that the theorem was compiled again here: nothing is run in Lean.
Every ZIP is opened (names, CRC, SHA-256 of both members, boundary, status); all tree and result files of the bundle are hashed if BUNDLE_RUNS is given.
Usage: recount.py WORK ADDITIONAL_ZIPS RETAINED_ZIPS OUT.json [BUNDLE_RUNS]"""
import hashlib, json, re, sys, zipfile
from pathlib import Path

W, ADD, RET, OUTFILE = map(Path, sys.argv[1:5])
RUNS = Path(sys.argv[5]) if len(sys.argv) > 5 else None
INP = W / "inputs"
sha = lambda b: hashlib.sha256(b).hexdigest()
AX = ["Classical.choice", "Lean.ofReduceBool", "Lean.trustCompiler", "Quot.sound", "propext"]
PINS = {"catalog_sha256": "acaf6323a2539be869304f42263f80a87db95be1b998e41638dba9bca4d63d72", "checker_sha256": "894d116d90abc27ad351e6a20bc8f40b7ba3795afa6092ef6444dfc3d8616259",
        "catalog_object_sha256": "364e847f59f0ce04b4d55ac19e3191d879902a36a3c1d6d1a2763870bb5bbdba"}
TABLE = "c16cc3da2171b3baf867bfdb968d81b920a48b90ff60fa0e41810d43f06aec6b"
problems, n = [], {}


def test(ok, name, what=""):
    n[name] = n.get(name, 0) + 1
    if not ok:
        problems.append(f"{name}: {what}")


test(sha((INP / "contexts.jsonl").read_bytes()) == TABLE, "context table")
table = [json.loads(l) for l in (INP / "contexts.jsonl").read_bytes().splitlines()]
sums = {f: h for h, f in (l.split("  ", 1) for l in (INP / "bundle-SHA256SUMS").read_text().splitlines())}


def entry(e, ax, inputs, where):
    k = e["ctx"]
    test(e["theorem"] == f"Budget64Local.context{k}" and ax.get(e["theorem"]) == AX, "theorem name and recorded axioms", f"{where} {k}")
    test(e["missing"] == table[k]["missing"] and e["occupied"] == table[k]["occupied"], "boundary = table", f"{where} {k}")
    test(inputs == PINS, "input pins", f"{where} {k}")
    return k


bundle, bundle_leaves, files = [], 0, sorted((INP / "Lean groups").glob("*.json"))
tree_hash = {}
for f in files:
    r = json.loads(f.read_bytes())
    ids = [entry(e, r["axioms"], r["inputs"], f.name) for e in r["contexts"]]
    test(len(r["axioms"]) == len(ids) and r["leaves"] == sum(e["leaves"] for e in r["contexts"]) and f.name == f"Contexts{ids[0]:04d}To{ids[-1]:04d}.json", "group totals", f.name)
    for e in r["contexts"]:
        test(sums.get(f"runs/ctx-{e['ctx']}-b64.json.gz") == e["tree_sha256"] and sums.get(f"runs/ctx-{e['ctx']}-b64.result.json") == e["result_sha256"], "receipt hashes = public bundle list", e["ctx"])
        tree_hash[e["ctx"]] = e
    test("independent_import" not in r, "group receipt records a single compilation", f.name)
    bundle += ids
    bundle_leaves += r["leaves"]
test(len(bundle) == len(set(bundle)), "no context in two groups")
test(len(sums) == 2 * len(bundle), "bundle list has a tree and a result for every group context")
hashed = None
if RUNS:
    hashed = 0
    for name, h in sums.items():
        test(sha((RUNS / name.split("/", 1)[1]).read_bytes()) == h, "file of the bundle = public bundle list", name)
        hashed += 1
p = json.loads((INP / "Pilot groups/Contexts0122To0840.json").read_bytes())
pilots = [entry(e, p["axioms"], p["inputs"], "pilots") for e in p["contexts"]]
test(p["independent_import"] is True, "pilot receipt records a second import")

stores, zleaves, dup = {}, {}, {}
for store, folder in (("additional", ADD), ("retained", RET)):
    got = []
    for f in sorted(folder.glob("*.zip")):
        k = int(re.fullmatch(r"Context(\d{4})\.zip", f.name)[1])
        with zipfile.ZipFile(f) as z:
            test(sorted(z.namelist()) == sorted([f"ctx-{k}-b64.json.gz", f"ctx-{k}-b64.result.json", "verification.json"]) and z.testzip() is None, "ZIP members and CRC", f.name)
            tree, result, v = z.read(f"ctx-{k}-b64.json.gz"), z.read(f"ctx-{k}-b64.result.json"), json.loads(z.read("verification.json"))
        e = v["context"]
        test(entry(e, v["imported"], v["inputs"], f.name) == k, "ZIP number", f.name)
        test(sha(tree) == e["tree_sha256"] and sha(result) == e["result_sha256"], "ZIP members = hashes in the receipt", f.name)
        test(v["table_sha256"] == TABLE and v["imported"].get(f"Budget64Recovered{k}.excludes_recorded") == AX and len(v["imported"]) == 2, "second import recorded in the ZIP receipt", f.name)
        r = json.loads(result)
        test(r["ctx"] == k and r["status"] == "closed" and r["budget"] == 64 and r["leaves"] == e["leaves"] and r["replay"]["ok"] is True, "result in the ZIP", f.name)
        got.append(k)
        zleaves[k] = e["leaves"]
        dup.setdefault(k, []).append((v["source_sha256"], e["tree_sha256"]))
    stores[store] = got
    test(len(got) == len(set(got)), "no duplicate ZIP in a store")
zips = set(stores["additional"]) | set(stores["retained"])
both = set(stores["additional"]) & set(stores["retained"])
for k in sorted(both):
    test(len({s for s, _ in dup[k]}) == 1, "two stored copies name the same Lean source", k)
ref = json.loads((INP / "Catalog symmetries/Reflected context verification.json").read_bytes())
reflected = sorted(map(int, ref["images_and_covering_contexts"]))
for k in reflected:
    test(ref["independently_imported"].get(f"Budget64Reflected.context{k}") == AX, "reflected receipt", k)
direct = set(bundle) | set(pilots) | zips
union = direct | set(reflected)

orbit = json.loads((INP / "Orbit cover/Verified 310-point orbit cover.json").read_bytes())
omitted, retained = set(orbit["omitted_by_symmetry"]), set(orbit["retained_indices"])
prefix = set()
for f in (INP / "Proved prefixes").glob("*.json"):
    m = re.fullmatch(r"Budget64Prefix(\d+)Count(\d+)", f.stem)
    prefix |= set(range(int(m[1]), int(m[1]) + int(m[2])))
test(len(omitted) == len(orbit["omitted_by_symmetry"]) and len(retained) == len(orbit["retained_indices"]), "orbit lists without repetition")
test(not omitted & retained and not omitted & prefix and not retained & prefix and omitted | retained | prefix == set(range(4096)), "4,096 = prefix + omitted + retained")
# the selection itself: each omitted context has an image (recorded symmetry) that conflicts with every omitted context
src = json.loads((INP / "balanced-v2-source.json").read_bytes())
shapes = [tuple(x) for x in src["states"]]
pos = {s: i for i, s in enumerate(shapes)}
tr = lambda s: tuple(sum(v >= j for v in s) for j in range(1, 6))
co = lambda s: tuple(5 - v for v in reversed(s))
PERM = [[pos[tr(s)] for s in shapes], [pos[co(s)] for s in shapes], [pos[co(tr(s))] for s in shapes]]
bits = lambda s: sum(1 << i for i in s)
P = [(bits(r["missing"]), bits(r["occupied"])) for r in table]
sel = [list(map(int, l.split())) for l in (INP / "Orbit cover/Orbit selection.txt").read_text().splitlines()]
test(sha((INP / "Orbit cover/Orbit selection.txt").read_bytes()) == orbit["selection_sha256"] and sha((INP / "Orbit cover/Budget64OrbitCover.lean").read_bytes()) == orbit["source_sha256"], "orbit files = receipt")
test({e[0] for e in sel} == omitted and len(sel) == len(omitted), "selection file lists the omitted contexts")
conflicts = 0
for k, s, m, o, a, b in sel:
    img = tuple(bits(i for i in range(252) if x >> PERM[s][i] & 1) for x in (m, o))
    test((m, o) == P[k] and img == (a, b), "selection entry = table and image", k)
    clear = [q for q in omitted if not (a & P[q][1]) and not (b & P[q][0])]
    test(not clear, "image of an omitted context conflicts with every omitted context", (k, clear[:3]))
    conflicts += len(omitted) - len(clear)

out = dict(
    contexts=4096, group_files=len(files), group_contexts=len(bundle), group_leaves=bundle_leaves, pilots=pilots, pilot_leaves=p["leaves"],
    zips=dict(additional=len(stores["additional"]), retained=len(stores["retained"]), files=len(stores["additional"]) + len(stores["retained"]), distinct=len(zips), in_both=len(both), leaves_distinct=sum(zleaves.values())),
    reflected=reflected, reflected_not_direct=sorted(set(reflected) - direct), reflected_also_direct=sorted(set(reflected) & direct),
    overlaps=dict(bundle_pilots=len(set(bundle) & set(pilots)), bundle_zips=len(set(bundle) & zips), pilots_zips=len(set(pilots) & zips)),
    direct=len(direct), with_receipt=len(union), without_receipt=4096 - len(union), stored_trees_distinct_contexts=len(direct),
    second_import_recorded_in_the_receipt=len(set(pilots) | zips | set(reflected)),
    prefix=len(prefix), prefix_with_receipt=len(prefix & union), omitted=len(omitted), omitted_with_receipt=len(omitted & union), retained=len(retained), retained_with_receipt=len(retained & union),
    retained_without_receipt=len(retained - union), bundle_files_hashed=hashed, orbit_pairs_in_conflict=conflicts,
    checks=n, problems=problems)
OUTFILE.write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
