"""Copy the trees that the fixed sample needs (and the group-mates needed to rebuild the group sources) into the work folder.
Usage: copy_sample.py WORK BUNDLE_RUNS ADDITIONAL_ZIPS RETAINED_ZIPS"""
import hashlib, json, shutil, sys
from pathlib import Path
W, runs, add, ret = map(Path, sys.argv[1:5])
s = json.loads((W / "out/sample.json").read_bytes())
groups = {e["ctx"]: f.name for f in (W / "inputs/Lean groups").glob("*.json") for e in json.loads(f.read_bytes())["contexts"]}
need = set(s["covering"]) | {2513, 2886}     # 2513 and 2886: only for the control with the public 72- and 71-vectors (feasible.py), not part of the sample
for k in s["bundle"]:
    need |= {e["ctx"] for e in json.loads((W / "inputs/Lean groups" / groups[k]).read_bytes())["contexts"]}
d = W / "data/bundle"; d.mkdir(parents=True, exist_ok=True)
for k in sorted(need):
    for ext in (".json.gz", ".result.json"):
        shutil.copyfile(runs / f"ctx-{k}-b64{ext}", d / f"ctx-{k}-b64{ext}")
n = 0
for store, src in (("additional", add), ("retained", ret)):
    d = W / "data" / store; d.mkdir(parents=True, exist_ok=True)
    for k in [*s["recomputed"], 641]:
        f = src / f"Context{k:04d}.zip"
        if f.is_file():
            shutil.copyfile(f, d / f.name); n += 1
print(len(need), "bundle contexts copied;", n, "ZIPs copied")
