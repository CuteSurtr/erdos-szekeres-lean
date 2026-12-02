"""Is the Lean catalog of the receipts the same table of rows as the JSON catalog used by the tree checkers?
1. The Lean source of the catalog is rendered again (with the generator files named on the command line) and compared with the SHA-256 that the public export pins for
   BalancedCover62Proof/Catalog.lean.  2. The literal rows are then read back out of that Lean text by this program and compared one by one with the JSON rows
   (support, demand and the packed code, base 2^22).  Nothing is compiled; the step from the source to the compiled object is not checked here.
Usage: catalogcheck.py WORK GENERATOR_DIR OUT_CATALOG.lean OUT.json"""
import hashlib, json, re, sys
from pathlib import Path
W, GEN, OUTLEAN, OUTFILE = map(Path, sys.argv[1:5])
sys.set_int_max_str_digits(0)
sys.path.insert(0, str(GEN))
import omission_fused_export as fused
import omission_lean_export as plain
from omission_row_probe import read_rows

raw = (W / "inputs/balanced-v2-source.json").read_bytes()
spec = json.loads((W / "inputs/final312-export.json").read_bytes())
n, rows = read_rows(json.loads(raw))
ns = spec["namespace"]
end = f"end {ns}\n"
text = plain.catalog_source(n, rows, spec["base"], ns, spec["source_sha256"])
text = text[:-len(end)] + "\n" + fused.FUSED_HELPER + "\n" + end
h = hashlib.sha256(text.encode()).hexdigest()
tests = {"JSON catalog = source pinned by the public export": hashlib.sha256(raw).hexdigest() == spec["source_sha256"],
         "rendered Lean catalog = SHA-256 pinned by the public export": h == spec["files"]["BalancedCover62Proof/Catalog.lean"]}
OUTLEAN.write_text(text)
# read the rows back from the Lean text
found = []
chunks = re.findall(r"def rows(\d+) : Array \(Finset \(Fin 252\) × ℕ × ℕ\) := #\[\n(.*?)\n\]\n", text, re.S)
order = re.search(r"def rowChunks := #\[(.*?)\]", text)[1].split(", ")
for name, body in chunks:
    lines = body.split("\n")
    for j, l in enumerate(lines):
        m = re.fullmatch(r"  \(\{([0-9, ]*)\}, (\d+), (\d+)\)(,?)", l)
        if not m or (m[4] == "," ) == (j == len(lines) - 1):
            raise SystemExit("unexpected line in the Lean catalog")
        found.append((int(name), [int(x) for x in m[1].split(", ")], int(m[2]), int(m[3])))
tests["chunks of 128 rows in the stated order"] = [f"rows{s}" for s, _ in chunks] == order == [f"rows{s}" for s in range(0, 3131, 128)] and all(found[r][0] == r // 128 * 128 for r in range(len(found)))
tests["accessors of the Lean catalog"] = all(x in text for x in ("def row (r : Fin 3131) := (rowChunks[r.val / 128]!)[r.val % 128]!\n", "def support (r : Fin 3131) : Finset (Fin 252) := (row r).1\n",
                                                                 "def demand (r : Fin 3131) : ℕ := (row r).2.1\n", "def code (r : Fin 3131) : ℕ := (row r).2.2\n", "def base : ℕ := 4194304\n"))
js = json.loads(raw)["constraints"]
tests["3,131 rows of the Lean text = JSON rows (support, demand, code)"] = len(found) == len(js) == 3131 and all(
    f[1] == c["support"] and f[2] == c["rhs"] and f[3] == sum(1 << (22 * i) for i in c["support"]) for f, c in zip(found, js))
out = dict(lean_catalog_sha256=h, characters=len(text), rows=len(found), tests=tests, problems=[k for k, v in tests.items() if not v])
OUTFILE.write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
