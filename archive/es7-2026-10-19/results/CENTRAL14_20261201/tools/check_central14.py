#!/usr/bin/env python3
"""Independent check of the literals in Central14Witness.lean and CentralAreaObstructions.lean.

Standard library only; imports none of the generators. Usage: python3 -I check_central14.py RECORD_DIRECTORY
"""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json
import random
import re
import sys

HERE = Path(sys.argv[1])
WIT = (HERE / "Central14Witness.lean").read_text(encoding="utf-8")
AREA = (HERE / "CentralAreaObstructions.lean").read_text(encoding="utf-8")
passed = 0


def ok(condition, text):
    global passed
    if not condition:
        raise SystemExit("FAILED: " + text)
    passed += 1
    print("ok   ", text)


masks = [int(x) for x in re.findall(r"\d+", re.search(r"def positiveMasks : Array Nat := #\[\n(.*?)\n\]", WIT, re.S).group(1))]
ok(len(masks) == 14, "positiveMasks has 14 entries")


def lean_chi(a, b, c):
    if a == b or a == c or b == c:
        return 0
    return 1 if masks[a] >> (b * 14 + c) & 1 else -1


raw = json.loads((HERE / "small-area-patterns/central14_0.chirotope.json").read_text())
signs = {tuple(r[:3]): r[3] for r in raw["chi"]}
ok(len(signs) == 364 and set(signs) == set(combinations(range(14), 3)) and set(signs.values()) == {1, -1},
   "central14_0.chirotope.json gives a sign for each of the 364 triples")


def chi(a, b, c):
    if len({a, b, c}) < 3:
        return 0
    return signs[tuple(sorted((a, b, c)))] * (-1) ** ((a > b) + (a > c) + (b > c))


ok(all(lean_chi(a, b, c) == chi(a, b, c) for a in range(14) for b in range(14) for c in range(14)),
   "Lean chi = the alternating extension of the 364 signs (all 2,744 ordered triples)")
ok(all(chi(a, b, c) == chi(13 - a, 13 - b, 13 - c) for a, b, c in combinations(range(14), 3)),
   "i -> 13-i preserves every sign; it is an involution without fixed points")
for a, b, c, d in combinations(range(14), 4):
    if {chi(b, c, d), -chi(a, c, d), chi(a, b, d), -chi(a, b, c)} != {1, -1}:
        raise SystemExit("FAILED: acyclicity")
ok(True, "all 1,001 circuits contain both signs (uniform and acyclic)")
for a in range(14):
    for b, c, d, e in combinations([i for i in range(14) if i != a], 4):
        terms = {chi(a, b, c) * chi(a, d, e), -chi(a, b, d) * chi(a, c, e), chi(a, b, e) * chi(a, c, d)}
        if terms != {1, -1}:
            raise SystemExit("FAILED: three-term relation")
ok(True, "all 14*715 three-term Grassmann-Pluecker sign conditions hold")
bad = 0
for x1 in range(14):
    for x2, x3 in combinations([v for v in range(14) if v != x1], 2):
        for y in combinations(range(14), 3):
            lhs = chi(x1, x2, x3) * chi(*y)
            terms = (chi(y[0], x2, x3) * chi(x1, y[1], y[2]), chi(y[1], x2, x3) * chi(y[0], x1, y[2]),
                     chi(y[2], x2, x3) * chi(y[0], y[1], x1))
            bad += lhs not in terms
ok(bad == 0, "the full basis-exchange condition (B2') holds as well (14*78*364 choices; not stated in Lean)")


def inside(p, a, b, c):
    o = chi(a, b, c)
    return o * chi(a, b, p) > 0 and o * chi(b, c, p) > 0 and o * chi(c, a, p) > 0


nonconvex = {}
for q in combinations(range(14), 4):
    hit = [p for p in q if inside(p, *[i for i in q if i != p])]
    product = 1
    for t in combinations(q, 3):
        product *= chi(*t)
    if (product != 1) != bool(hit):
        raise SystemExit("FAILED: the product test differs from the interior-point test")
    nonconvex[q] = bool(hit)
ok(True, "Lean's convexFour (product of four signs) = no label inside the triangle of the other three, on all 1,001 four-sets")
sevens = list(combinations(range(14), 7))
ok(len(sevens) == 3432 and all(any(nonconvex[q] for q in combinations(s, 4)) for s in sevens),
   "each of the 3,432 seven-subsets contains a non-convex four-subset")
largest = max(k for k in range(3, 8) if any(not any(nonconvex[q] for q in combinations(s, 4)) for s in combinations(range(14), k)))
print("info  largest abstractly convex subset:", largest)

# ---------------------------------------------------------------- the twelve-area identity
terms = [(tuple(t["triple"]), t["sign"]) for t in json.loads((HERE / "small-area-patterns/central14_0.json").read_text())["terms"]]
ok(len(terms) == 12 and all(chi(*t) == s for t, s in terms), "the 12 prescribed area signs hold in the sign table")


def area(a, b, c):
    return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])


def identity_holds(pairs, rows, rng):
    """Sum of signed areas is the zero polynomial: test it on many random integer generators and as a 2-form."""
    for _ in range(200):
        u = [(rng.randint(-10**9, 10**9), rng.randint(-10**9, 10**9)) for _ in range(pairs)]
        p = u + [(-x, -y) for x, y in reversed(u)]
        if sum(s * w * area(*(p[i] for i in t)) for t, s, w in rows):
            return False
    # exact: area(a,b,c) = a^b + b^c + c^a as alternating forms in the generators
    total = Counter()
    for t, s, w in rows:
        g = [(i, 1) if i < pairs else (2 * pairs - 1 - i, -1) for i in t]
        for (i, e), (j, f) in ((g[0], g[1]), (g[1], g[2]), (g[2], g[0])):
            if i != j:
                key, sign = ((i, j), 1) if i < j else ((j, i), -1)
                total[key] += s * w * e * f * sign
    return not any(total.values())


rng = random.Random(20261201)
ok(identity_holds(7, [(t, s, 1) for t, s in terms], rng), "area_identity: the signed sum of 12 areas is identically zero (exact)")

# ---------------------------------------------------------------- the 50-term certificate
cert = json.loads((HERE / "central14-biquadratic.json").read_text())["positive_dependence"]
weights, total, used = [], Counter(), set()
for record in cert:
    a, b, c, d, e = record["GP_source"]["anchor_and_four"]
    pairs = [((a, b, c), (a, d, e), 1), ((a, b, d), (a, c, e), -1), ((a, b, e), (a, c, d), 1)]
    s = [k * chi(*x) * chi(*y) for x, y, k in pairs]
    big, small = record["GP_source"]["larger"], record["GP_source"]["smaller"]
    if s.count(s[big]) != 1 or big == small or record["weight"] < 1:
        raise SystemExit("FAILED: certificate row")
    for t in pairs[big][:2]:
        total[tuple(sorted(t))] += record["weight"]
    for t in pairs[small][:2]:
        total[tuple(sorted(t))] -= record["weight"]
    for x, y, _ in pairs:
        used |= {tuple(sorted(x)), tuple(sorted(y))}
    weights.append(record["weight"])
ok(len(cert) == 50 and sum(weights) == 51 and not any(total.values()) and len(used) == 122,
   "50 strict bracket-product comparisons with total weight 51 cancel exactly; 122 brackets are used")
g_lines = re.findall(r"have g(\d+) : b(\S+) \* b(\S+) = b(\S+) \* b(\S+) \+ b(\S+) \* b(\S+) := by", WIT)
got = []
for number, *names in g_lines:
    triples = [tuple(map(int, n.split("_"))) for n in names]
    got.append((frozenset(triples[0:2]), frozenset(triples[2:4])))
want = []
for record in cert:
    a, b, c, d, e = record["GP_source"]["anchor_and_four"]
    pairs = [((a, b, c), (a, d, e)), ((a, b, d), (a, c, e)), ((a, b, e), (a, c, d))]
    want.append(tuple(frozenset(tuple(sorted(t)) for t in pairs[record["GP_source"][k]]) for k in ("larger", "smaller")))
ok(len(g_lines) == 50 and got == want, "the 50 relations g0..g49 in no_realization are those of the certificate, in order")
chain = re.search(r"have total := (.*)\n", WIT).group(1)
ok(Counter(map(int, re.findall(r"\bl(\d+)\b", chain))) == Counter({i: w for i, w in enumerate(weights)}),
   "the final sum in no_realization uses each inequality with its weight")

# ---------------------------------------------------------------- the six area patterns
found = {}
for m in re.finditer(r"theorem (\w+)_identity \((.*?) : ℝ × ℝ\) :\n(.*?) = 0 := by", AREA, re.S):
    name, args, body = m.group(1), m.group(2).split(), m.group(3)
    rows = []
    for part in body.split("+\n"):
        mm = re.fullmatch(r"\s*(-?)\((\d+) \* \(area (\S+) (\S+) (\S+)\)\)\s*", part)
        point = lambda x: int(x[1:]) if x.startswith("u") else 2 * len(args) - 1 - int(re.fullmatch(r"\(-u(\d+)\)", x).group(1))
        rows.append((tuple(point(x) for x in mm.groups()[2:]), -1 if mm.group(1) else 1, int(mm.group(2))))
    hyp = re.search(r"theorem %s_impossible .*?: False := by" % name, AREA, re.S).group(0)
    positive = len(re.findall(r"\(h\d+ : 0 < area", hyp))
    negative = len(re.findall(r"\(h\d+ : area \S+ \S+ \S+ < 0\)", hyp))
    if positive != sum(s > 0 for _, s, _ in rows) or negative != sum(s < 0 for _, s, _ in rows):
        raise SystemExit("FAILED: hypotheses of " + name)
    found[name] = (len(args), rows)
ok(list(found) == ["pattern00", "pattern01", "pattern02", "central14_0", "central14_1", "central14_2"], "six named patterns")
for name, (pairs, rows) in found.items():
    ok(identity_holds(pairs, rows, rng), "%s: %d areas on %d generators sum to zero identically" % (name, len(rows), pairs))
ok(found["central14_0"] == found["central14_1"], "central14_0 and central14_1 are the same pattern (so five different patterns)")
ok(len({(p, tuple(r)) for p, r in found.values()}) == 5, "five different patterns")
ok([(t, s) for t, s, w in found["central14_0"][1]] == terms, "central14_0 is the area identity of Central14Witness")
listed = {r["id"]: r for f in ("area-patterns", "small-area-patterns") for r in json.loads((HERE / f / "manifest.json").read_text())}
for name, (pairs, rows) in found.items():
    r = listed[name]
    if (r["pairs"], [(tuple(t["triple"]), t["sign"], t["weight"]) for t in r["terms"]]) != (pairs, rows):
        raise SystemExit("FAILED: manifest differs for " + name)
ok(True, "the six identities equal the pattern manifests")
print("ALL %d CHECKS PASSED" % passed)
