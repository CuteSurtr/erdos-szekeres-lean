"""Fix the random sample before anything is checked.

Strata (ids are read from the receipts only):
  bundle      contexts named in the 534 group receipts ("Lean groups")
  recomputed  contexts with at least one ZIP in either of the two ZIP stores
  pilots      the two contexts of the pilot receipt (taken whole)
  reflected   the contexts of the reflected receipt (taken whole)
  covering    the contexts on which the reflected ones rest (taken whole, not random)

Order inside a random stratum: SHA-256 of "<seed>:<stratum>:<context>" in hexadecimal, ascending; the first n are taken.
Usage: select_sample.py INPUTS ADDITIONAL_ZIPS RETAINED_ZIPS OUT.json
"""
import hashlib
import json
from pathlib import Path
import re
import sys

SEED = "b64sample-2026-12-01"
N_BUNDLE, N_RECOMPUTED = 80, 30


def ranked(stratum, ids):
    return sorted(ids, key=lambda k: hashlib.sha256(f"{SEED}:{stratum}:{k}".encode()).hexdigest())


def main():
    inputs, add, ret, out = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3]), Path(sys.argv[4])
    if out.exists():
        raise SystemExit("the sample is already fixed; never redraw")
    bundle = sorted(e["ctx"] for f in (inputs / "Lean groups").glob("*.json") for e in json.loads(f.read_bytes())["contexts"])
    pilots = [e["ctx"] for e in json.loads((inputs / "Pilot groups/Contexts0122To0840.json").read_bytes())["contexts"]]
    zips = {}
    for store, folder in (("additional", add), ("retained", ret)):
        for f in folder.glob("Context*.zip"):
            zips.setdefault(int(re.fullmatch(r"Context(\d{4})\.zip", f.name)[1]), []).append(store)
    ref = json.loads((inputs / "Catalog symmetries/Reflected context verification.json").read_bytes())
    reflected = sorted(map(int, ref["images_and_covering_contexts"]))
    covering = sorted({j for v in ref["images_and_covering_contexts"].values() for j in v[2]})
    s_bundle = sorted(ranked("bundle", bundle)[:N_BUNDLE])
    s_rec = sorted(ranked("recomputed", zips)[:N_RECOMPUTED])
    rec = dict(seed=SEED, rule='sha256("<seed>:<stratum>:<context>") ascending, first n',
               population=dict(bundle=len(bundle), recomputed=len(zips), pilots=len(pilots), reflected=len(reflected), covering=len(covering)),
               bundle=s_bundle, recomputed=s_rec, recomputed_stores={str(k): sorted(zips[k]) for k in s_rec},
               pilots=sorted(pilots), reflected=reflected, covering=covering,
               distinct_random_and_whole=len(set(s_bundle) | set(s_rec) | set(pilots) | set(reflected)),
               distinct_trees_with_covering=len(set(s_bundle) | set(s_rec) | set(pilots) | set(covering)))
    out.write_text(json.dumps(rec, indent=1) + "\n")
    print(json.dumps({k: v for k, v in rec.items() if k not in ("bundle", "recomputed", "recomputed_stores", "covering")}))


if __name__ == "__main__":
    main()
