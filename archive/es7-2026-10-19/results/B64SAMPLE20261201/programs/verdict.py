"""One line per result file: is everything as expected?  Usage: verdict.py WORK"""
import json, sys
from pathlib import Path
OUT = Path(sys.argv[1]) / "out"
bad = 0
for name in ("prepare", "compare", "tapes", "symmetry", "recount", "second-symmetry", "feasible", "controls", "more-controls", "catalog"):
    p = json.loads((OUT / f"{name}.json").read_bytes())["problems"]
    bad += len(p)
    print(f"{name}: {len(p)} problems", *p[:3])
t = json.loads((OUT / "toy.json").read_bytes())
bad += t["wrong"] + t["verdicts_differ"] + t["lines_differ"]
print("toy:", t["wrong"], "wrong,", t["verdicts_differ"], "different verdicts,", t["lines_differ"], "different lines")
print("ALL AS EXPECTED" if not bad else "PROBLEMS")
sys.exit(1 if bad else 0)
