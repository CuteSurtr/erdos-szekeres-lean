"""Program D: the three symmetries of the row catalog and the eight reflected contexts, in exact integers (standard library only).
Transfer used for a context k, a symmetry s (an involution of the 252 states) and a 0/1 vector h that fits k and satisfies all rows:
  g(i) = h(s(i)) has as many ones as h, satisfies every base row (s permutes the 2,685 base rows), hence also the 446 derived rows
  (each of them follows from earlier rows for 0/1 vectors: the recorded integer derivation is replayed here), and fits the image of k.
  g lies in exactly one context q of the 4,096 (complete partition, checked by treecheck), and q must be compatible with the image.
  So k is excluded at budget 64 as soon as every compatible q is excluded.
Usage: symcheck.py WORK OUT.json"""
import hashlib, json, random, re, sys
from itertools import combinations_with_replacement
from pathlib import Path

W, OUTFILE = Path(sys.argv[1]), Path(sys.argv[2])
INP = W / "inputs"
sha = lambda b: hashlib.sha256(b).hexdigest()
res, problems = {}, []


def test(ok, what):
    res.setdefault("tests", {})[what] = bool(ok)
    if not ok:
        problems.append(what)


src = json.loads((INP / "balanced-v2-source.json").read_bytes())
states = [tuple(x) for x in src["states"]]
rows = [(tuple(c["support"]), c["rhs"]) for c in src["constraints"]]
NB, NR = 2685, 3131
test(len(rows) == NR and len(states) == 252, "252 states and 3,131 rows")
test(set(states) == {tuple(sorted(p, reverse=True)) for p in combinations_with_replacement(range(6), 5)} and len(set(states)) == 252,
     "the states are exactly the 252 partitions inside a 5 x 5 square")
index = {s: i for i, s in enumerate(states)}
# cells of the diagram as a 5 x 5 matrix; T = transpose, C = complement rotated by 180 degrees, TC = C after T
cells = [[[int(j < s[i]) for j in range(5)] for i in range(5)] for s in states]
shape = lambda m: tuple(sum(r) for r in m)
T = [index[shape([[m[j][i] for j in range(5)] for i in range(5)])] for m in cells]
C = [index[shape([[1 - m[4 - i][4 - j] for j in range(5)] for i in range(5)])] for m in cells]
TC = [C[T[i]] for i in range(252)]
SYM = [T, C, TC]
for name, p in zip("T C TC".split(), SYM):
    test(sorted(p) == list(range(252)) and all(p[p[i]] == i for i in range(252)), f"{name} is an involution of the states")
test(TC == [T[C[i]] for i in range(252)], "T and C commute")
rowset = {}
for r, (s, d) in enumerate(rows):
    test((frozenset(s), d) not in rowset, "rows are distinct") if (frozenset(s), d) in rowset else rowset.setdefault((frozenset(s), d), r)
res["tests"]["rows are distinct"] = len(rowset) == NR
images, into = [], []
for p in SYM:
    im = [rowset.get((frozenset(p[i] for i in s), d)) for s, d in rows]
    images.append(im[:NB])
    into.append(sum(x is not None for x in im))
for name, im in zip("T C TC".split(), images):
    test(None not in im and sorted(im) == list(range(NB)), f"{name} permutes the 2,685 base rows, demands included")
res["rows_of_3131_mapped_into_the_catalog"] = into
test(into == [2909, 2934, 2992], "numbers of rows mapped into the catalog as in the public record (2,909 / 2,934 / 2,992)")
# the data files of the receipt
gen = json.loads((INP / "Catalog symmetries/Catalog symmetry verification.json").read_bytes())
ref = json.loads((INP / "Catalog symmetries/Reflected context verification.json").read_bytes())
text = lambda xs: "".join(f"{x}\n" for x in xs).encode()
data = {"ferrers.txt": text(sum(v * 6 ** i for i, v in enumerate(s)) for s in states),
        "state-permutations.txt": text(x for p in SYM for x in p), "row-permutations.txt": text(x for im in images for x in im)}
for n, b in data.items():
    test(sha(b) == gen["data_sha256"][n] == ref["generic_data_sha256"][n], f"{n} rebuilt with the SHA-256 of both receipts")
test(sha((INP / "Catalog symmetries/CatalogSymmetry.lean").read_bytes()) == gen["source_sha256"] == ref["generic_source_sha256"], "CatalogSymmetry.lean has the SHA-256 of both receipts")

# the 446 derivations
cuts = json.loads((INP / "balanced-v2-cuts.json").read_bytes())
test(sha((INP / "balanced-v2-cuts.json").read_bytes()) == src["cover_certificate_sha256"], "cut certificate = SHA-256 named in the catalog")


def cut_margin(proof, rows_before):
    """positive margin: sum w_r d_r > c (d - 1) + sum over all states of max(0, load - c [state in support])"""
    c, w, s, d = proof["capacity"], proof["weights"], set(proof["support"]), proof["rhs"]
    if not (type(c) is int and c >= 0 and type(d) is int and d >= 1 and all(type(r) is int and 0 <= r < len(rows_before) and type(x) is int and x >= 0 for r, x in w) and len({r for r, _ in w}) == len(w)):
        return None
    load = [0] * 252
    for r, x in w:
        for i in rows_before[r][0]:
            load[i] += x
    return sum(x * rows_before[r][1] for r, x in w) - c * (d - 1) - sum(max(0, load[i] - (c if i in s else 0)) for i in range(252))


margins = []
for j, pr in enumerate(cuts["proofs"]):
    ok = pr["row"] == NB + j and tuple(pr["support"]) == rows[NB + j][0] and pr["rhs"] == rows[NB + j][1]
    m = cut_margin(pr, rows[:NB + j])
    if not ok or m is None or m <= 0:
        problems.append(f"derived row {NB + j}")
    margins.append(m)
test(len(margins) == NR - NB and min(margins) > 0, "all 446 derived rows follow from earlier rows (integer derivations replayed)")
res["cut_margins_minimum"] = min(margins)
test(cuts["base_rows"] == NB, "number of base rows in the cut certificate")

# the table and the eight contexts
table = [json.loads(l) for l in (INP / "contexts.jsonl").read_bytes().splitlines()]
pairs = [(frozenset(r["missing"]), frozenset(r["occupied"])) for r in table]
bits = lambda s: sum(1 << i for i in s)
receipts = {e["ctx"]: e for f in (INP / "Lean groups").glob("*.json") for e in json.loads(f.read_bytes())["contexts"]}


def image_of(p, k):
    return frozenset(i for i in range(252) if p[i] in pairs[k][0]), frozenset(i for i in range(252) if p[i] in pairs[k][1])


def compatible(im):
    return [q for q in range(4096) if not (im[0] & pairs[q][1]) and not (im[1] & pairs[q][0])]


lean = (INP / "Catalog symmetries/ReflectedBudget64.lean").read_text()
test(sha(lean.encode()) == ref["reflected_source_sha256"], "ReflectedBudget64.lean has the SHA-256 of the receipt")
stated = {}
for m in re.finditer(r"theorem context(\d+) : Void 64 \((\d+), (\d+)\) := by\n  apply cover_transfer (\d) 64 \((\d+), (\d+)\) \((\d+), (\d+)\) \(by native_decide\)\n"
                     r"  have table : alternatives \((\d+), (\d+)\) = \[(.*?)\] := by native_decide\n(.*?)(?=theorem|end )", lean, re.S):
    v = list(map(int, m.groups()[:10]))
    alt = [tuple(map(int, t)) for t in re.findall(r"\((\d+), (\d+)\)", m[11])]
    stated[v[0]] = (v[1:3], v[3], v[4:6], v[6:8], v[8:10], alt, list(map(int, re.findall(r"exact Budget64Local\.context(\d+)", m[12]))))
reflected = {}
for key, (a, b, listed) in ref["images_and_covering_contexts"].items():
    k = int(key)
    im = image_of(TC, k)
    alt = compatible(im)
    test((bits(im[0]), bits(im[1])) == (a, b), f"context {k}: image = receipt")
    test(alt == listed, f"context {k}: compatible contexts over all 4,096 = receipt")
    test(all(q in receipts for q in alt), f"context {k}: every compatible context has a group receipt")
    own = [bits(pairs[k][0]), bits(pairs[k][1])]
    s = stated.get(k)
    test(s is not None and s[0] == own == s[2] and s[1] == 2 and s[3] == [a, b] == s[4] and s[5] == [(bits(pairs[q][0]), bits(pairs[q][1])) for q in alt] and s[6] == alt,
         f"context {k}: statement, symmetry, image, list and proof lines in ReflectedBudget64.lean")
    reflected[k] = alt
test(sorted(stated) == sorted(reflected) == [122, 175, 217, 254, 595, 611, 641, 840], "eight reflected contexts")
cov = sorted({q for v in reflected.values() for q in v})
test(cov == ref["original_contexts"] and sum(receipts[q]["leaves"] for q in cov) == ref["original_weighted_leaves"], "covering contexts and their number of leaves = receipt")
res.update(reflected={k: v for k, v in reflected.items()}, covering_contexts=len(cov), covering_leaves=sum(receipts[q]["leaves"] for q in cov))
# completeness of the receipt's own claim: no other context outside the bundle is covered by the bundle through TC; the other symmetries for the record
extra = {}
for name, p in zip("T C TC".split(), SYM):
    extra[name] = [k for k in range(4096) if k not in receipts and all(q in receipts for q in compatible(image_of(p, k)))]
res["contexts_outside_the_bundle_covered_by_bundle_contexts_under"] = extra
test(extra["TC"] == sorted(reflected), "exactly these eight contexts outside the bundle are covered by bundle contexts through TC")

# random 0/1 vectors that satisfy all rows: their images satisfy all rows, have as many ones and fit the image
rnd = random.Random(20261201)
by_state = [[] for _ in range(252)]
for r, (s, d) in enumerate(rows):
    for i in s:
        by_state[i].append(r)


def random_feasible(k):
    h = [1] * 252
    for i in pairs[k][1]:
        h[i] = 0
    left = [sum(h[i] for i in s) - d for s, d in rows]
    if min(left) < 0:
        return None
    order = [i for i in range(252) if i not in pairs[k][0] and i not in pairs[k][1]]
    rnd.shuffle(order)
    for i in order:
        if all(left[r] > 0 for r in by_state[i]):
            h[i] = 0
            for r in by_state[i]:
                left[r] -= 1
    return h


tried = good = 0
ones = []
for k in sorted(reflected):
    for _ in range(25):
        h = random_feasible(k)
        if h is None:
            continue
        tried += 1
        ones.append(sum(h))
        im = image_of(TC, k)
        g = [h[TC[i]] for i in range(252)]
        fit = all(g[i] == 1 for i in im[0]) and all(g[i] == 0 for i in im[1])
        q = [q for q in range(4096) if all(g[i] for i in pairs[q][0]) and not any(g[i] for i in pairs[q][1])]
        ok = fit and len(q) == 1 and q[0] in reflected[k] and all(sum(g[i] for i in s) >= d for s, d in rows) and sum(g) == sum(h)
        for p in (T, C):
            g2 = [h[p[i]] for i in range(252)]
            ok = ok and all(sum(g2[i] for i in s) >= d for s, d in rows)
        good += ok
test(tried == good and tried > 0, "random feasible vectors: the images satisfy all 3,131 rows and land in a listed context")
res["random_vectors"] = dict(tried=tried, good=good, ones_min=min(ones), ones_max=max(ones))

# negative controls
ctl = {}
bad_perm = TC[:]
bad_perm[0], bad_perm[1] = bad_perm[1], bad_perm[0]
ctl["permutation with two values swapped: base rows permuted"] = all((frozenset(bad_perm[i] for i in s), d) in rowset and rowset[(frozenset(bad_perm[i] for i in s), d)] < NB for s, d in rows[:NB])
ctl["state numbers shifted by one: base rows permuted"] = all((frozenset((i + 1) % 252 for i in s), d) in rowset for s, d in rows[:NB])
test(all(TC[i] == 251 - i for i in range(252)), "TC is the reversal of the state numbers")
wrong = {"T": T, "C": C, "identity": list(range(252))}
for name, p in wrong.items():
    ctl[f"symmetry {name} instead of TC: contexts whose list equals the receipt"] = sum(compatible(image_of(p, k)) == v for k, v in reflected.items())
    ctl[f"symmetry {name} instead of TC: contexts covered by bundle contexts"] = sum(all(q in receipts for q in compatible(image_of(p, k))) for k in reflected)
ctl["missing and occupied swapped: contexts whose list equals the receipt"] = sum(compatible(image_of(TC, k)[::-1]) == v for k, v in reflected.items())
ctl["one covering context withheld: contexts still covered"] = sum(set(compatible(image_of(TC, k))) <= set(v[1:]) for k, v in reflected.items())
bad_cut = sum((lambda m: m is not None and m > 0)(cut_margin({**pr, "rhs": pr["rhs"] + 1}, rows[:NB + j])) for j, pr in enumerate(cuts["proofs"]))
ctl["derived row with demand + 1 accepted"] = bad_cut
zero = tot = 0
for j, pr in enumerate(cuts["proofs"]):
    for a in range(len(pr["weights"])):
        w = [list(x) for x in pr["weights"]]
        w[a][1] = 0
        tot += 1
        zero += cut_margin({**pr, "weights": w}, rows[:NB + j]) > 0
ctl["derivations with one weight set to 0: accepted"] = f"{zero} of {tot}"
later = {**cuts["proofs"][0], "weights": [[NB, 5]]}
ctl["derivation that uses the row itself"] = cut_margin(later, rows[:NB])
res["negative_controls"] = ctl
for name, v in ctl.items():
    if v not in (False, 0, None) and not name.startswith("derivations with one weight"):
        problems.append("control: " + name)
res["problems"] = problems
OUTFILE.write_text(json.dumps(res, indent=1) + "\n")
print(json.dumps({k: v for k, v in res.items() if k != "reflected"}, indent=1))
