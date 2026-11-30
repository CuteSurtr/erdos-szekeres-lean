#!/usr/bin/env python3
"""Independent comparison of the note, the two JSON certificates and the Lean literals.

Written separately from lean_data.py, verify.py, symmetry.py and verify_cut.py; it imports none of them.
Usage:  python3 -I check_note_against_lean.py REPOSITORY_ROOT
It reads
  docs/MINIMAL12_OBSTRUCTION.md               (the table, the two permutations, hull cycles, GP table)
  docs/certificates/minimal12/certificate.json
  docs/certificates/minimal12/c3-cut.json
  ErdosSzekeres/Minimal12/Data.lean           (the literals on which the Lean proofs run)
and recomputes every number of sections 1 to 3 of the note in integers.
"""
from collections import Counter
from itertools import combinations, permutations
from pathlib import Path
import json
import re
import sys

ROOT = Path(sys.argv[1])
NOTE = (ROOT / "docs/MINIMAL12_OBSTRUCTION.md").read_text(encoding="utf-8")
CERT = json.loads((ROOT / "docs/certificates/minimal12/certificate.json").read_text())
CUT = json.loads((ROOT / "docs/certificates/minimal12/c3-cut.json").read_text())
DATA = (ROOT / "ErdosSzekeres/Minimal12/Data.lean").read_text(encoding="utf-8")
passed = []


def ok(condition, text):
    if not condition:
        raise SystemExit("FAILED: " + text)
    passed.append(text)
    print("ok   ", text)


# ---------------------------------------------------------------- Lean literals
def lean_array(name):
    m = re.search(r"def %s : Array .*? := #\[\n(.*?)\]\n\n" % name, DATA, re.S)
    if not m:
        raise SystemExit("FAILED: no Lean array " + name)
    return m.group(1)


def ints(text):
    return [int(x) for x in re.findall(r"-?\d+", text)]


def rows(name):
    return [line for line in lean_array(name).split("\n") if line.strip()]


source = ints(lean_array("sourceLabels"))
lean_coordinates = []
for line in rows("coordinates"):
    v = ints(line)
    lean_coordinates.append([(v[2 * i], v[2 * i + 1]) for i in range(12)])
masks = [ints(line) for line in rows("positiveMasks")]
interiors = [tuple(ints(line)) for line in rows("interiorWitnesses")]
seeds = [tuple(ints(line)) for line in rows("cutSeeds")]
comparisons = []
for line in rows("comparisons"):
    v = ints(line)
    comparisons.append((tuple(v[:5]), tuple(v[5:7]), tuple(v[7:9]), tuple(v[9:11]), "true" in line))
contraction = []
for line in rows("contractionVectors"):
    v = ints(line)
    contraction.append([(v[2 * i], v[2 * i + 1]) for i in range(12)])
six = ints(lean_array("sixWitness"))
reflection = ints(lean_array("reflectionTable"))
ok(len(source) == 12 and len(lean_coordinates) == 4 and len(masks) == 12 and len(interiors) == 111
   and len(seeds) == 28 and len(comparisons) == 24 and len(contraction) == 12 and len(six) == 6
   and len(reflection) == 12, "Lean literal tables have 12, 4, 12, 111, 28, 24, 12, 6 and 12 rows")
index = {s: i for i, s in enumerate(source)}
ok(sorted(source) == sorted(CERT["labels"]) == [0, 2, 3, 4, 8, 10, 11, 12, 16, 18, 19, 20],
   "sourceLabels is a bijection onto the twelve labels V of the note")

# ---------------------------------------------------------------- the note's coordinate table
table = {}
head = re.search(r"\| Label \| Delete (\d+) \| Delete (\d+) \| Delete (\d+) \| Delete (\d+) \|", NOTE)
omitted = [int(x) for x in head.groups()]
for line in NOTE[head.end():].split("\n")[2:14]:
    cells = [c.strip() for c in line.strip().strip("|").split("|")]
    label = int(cells[0])
    for o, c in zip(omitted, cells[1:]):
        if c == "—":
            ok_dash = label == o
            if not ok_dash:
                raise SystemExit("FAILED: dash in the wrong place")
        else:
            table[o, label] = tuple(ints(c))
ok(len(table) == 44 and omitted == [0, 2, 3, 4], "the note's table has 4 columns of 11 integer points")
for w in CERT["deletion_witnesses"]:
    for label, x, y in w["points"]:
        if table[w["omitted"], label] != (x, y):
            raise SystemExit("FAILED: certificate.json differs from the note's table")
ok(sum(len(w["points"]) for w in CERT["deletion_witnesses"]) == 44, "certificate.json = the note's table (44 points)")
for column, o in enumerate(omitted):
    for i in range(12):
        expected = (0, 0) if source[i] == o else table[o, source[i]]
        if lean_coordinates[column][i] != expected:
            raise SystemExit("FAILED: Lean coordinates differ from the note's table")
ok([index[o] for o in omitted] == [0, 3, 6, 9], "Lean `coordinates` = the note's table; column i omits Lean label 3i")


def det(a, b, c):
    return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])


def sg(x):
    return (x > 0) - (x < 0)


# ---------------------------------------------------------------- the sign table
sign, count, minima = {}, 0, []
for o in omitted:
    labels = sorted(v for v in source if v != o)
    smallest = None
    for t in combinations(labels, 3):
        d = det(*(table[o, v] for v in t))
        count += 1
        if d == 0 or sign.setdefault(t, sg(d)) != sg(d):
            raise SystemExit("FAILED: zero determinant or disagreeing overlap")
        smallest = abs(d) if smallest is None else min(smallest, abs(d))
    minima.append(smallest)
ok(count == 660 and len(sign) == 220, "660 determinants nonzero, columns agree on overlaps, 220 triples determined")
ok(minima == [4, 12, 11, 6], "minimum absolute determinants 4, 12, 11, 6")


def chi(a, b, c):
    if len({a, b, c}) < 3:
        return 0
    inversions = (a > b) + (a > c) + (b > c)
    return sign[tuple(sorted((a, b, c)))] * (-1) ** inversions


for a in range(12):
    for b in range(12):
        m = sum(1 << c for c in range(12) if chi(source[a], source[b], source[c]) > 0)
        if masks[a][b] != m:
            raise SystemExit("FAILED: positiveMasks")
ok(True, "Lean `positiveMasks` = the sign table of the note (all 1,728 ordered triples)")


# ---------------------------------------------------------------- the permutations
def cycles(text):
    p = {v: v for v in source}
    for c in re.findall(r"\(([^()]*)\)", text):
        c = ints(c.replace("\\;", " "))
        for x, y in zip(c, c[1:] + c[:1]):
            p[x] = y
    return p


tau = cycles(re.search(r"\\tau=((?:\([^()]*\))+)", NOTE).group(1))
rho = cycles(re.search(r"\\rho=((?:\([^()]*\))+)", NOTE).group(1))
ok(all(tau[source[i]] == source[3 * (i // 3) + (i + 1) % 3] for i in range(12)),
   "Lean `turn` = the note's tau under sourceLabels")
ok(all(rho[source[i]] == source[reflection[i]] for i in range(12)), "Lean `reflectionTable` = the note's rho")
ok(CERT["symmetries"]["c3_images"] == [tau[v] for v in CERT["labels"]]
   and CERT["symmetries"]["reflection_images"] == [rho[v] for v in CERT["labels"]],
   "certificate.json carries the same tau and rho")
ok(all(tau[tau[tau[v]]] == v and tau[v] != v and tau[tau[v]] != v for v in source),
   "tau has order 3 and neither tau nor tau^2 fixes a label (free action)")
ok(all(rho[rho[v]] == v and rho[tau[rho[v]]] == tau[tau[v]] for v in source), "rho^2 = 1 and rho tau rho = tau^-1")
ok(all(chi(tau[a], tau[b], tau[c]) == chi(a, b, c) and chi(rho[a], rho[b], rho[c]) == -chi(a, b, c)
       for a in source for b in source for c in source), "tau preserves and rho reverses all 1,728 signs")

# ---------------------------------------------------------------- hull layers, convexity
def supporting_cycle(labels):
    nxt = {}
    for a in labels:
        for b in labels:
            if a != b and all(chi(a, b, c) > 0 for c in labels if c not in (a, b)):
                nxt[a] = b
    start = next(iter(nxt))
    out, v = [start], nxt[start]
    while v != start:
        out.append(v)
        v = nxt[v]
    return out


def same_cycle(x, y):
    return len(x) == len(y) and any(x[i:] + x[:i] == y for i in range(len(x)))


m = re.search(r"\(2,11,18,3,10,19\),\\qquad\(4,20,12\),\\qquad\(0,16,8\)", NOTE)
ok(m is not None, "the note states the hull cycles (2,11,18,3,10,19), (4,20,12), (0,16,8)")
rest = list(source)
for cyc in ([2, 11, 18, 3, 10, 19], [4, 20, 12], [0, 16, 8]):
    got = supporting_cycle(rest)
    ok(same_cycle(got, cyc) or same_cycle(got[::-1], cyc), "supporting-edge hull cycle " + str(tuple(cyc)))
    rest = [v for v in rest if v not in cyc]
ok(sorted(six) == sorted(index[v] for v in (2, 11, 18, 3, 10, 19)), "Lean `sixWitness` = the outer layer")

inside = {}
for quad in combinations(range(12), 4):
    for p in quad:
        a, b, c = (i for i in quad if i != p)
        s = lambda x, y, z: chi(source[x], source[y], source[z])
        o = s(a, b, c)
        if o * s(a, b, p) > 0 and o * s(b, c, p) > 0 and o * s(c, a, p) > 0:
            inside[quad] = (p, a, b, c)
ok(len(inside) == 111 and sorted(inside.values()) == sorted(interiors),
   "exactly 111 of the 495 four-subsets have an interior point; Lean `interiorWitnesses` lists exactly these")
sevens = list(combinations(range(12), 7))
ok(len(sevens) == 792 and all(any(q in inside for q in combinations(seven, 4)) for seven in sevens),
   "each of the 792 seven-subsets contains an interior-point circuit")
ok(all(q not in inside for q in combinations(sorted(six), 4)), "the six-set of the outer layer is abstractly convex")
for quad in combinations(source, 4):
    a, b, c, d = quad
    circuit = {chi(b, c, d), -chi(a, c, d), chi(a, b, d), -chi(a, b, c)}
    if circuit != {1, -1}:
        raise SystemExit("FAILED: acyclicity")
ok(True, "all 495 circuits contain both signs (acyclic)")
bad = 0
for x1 in source:
    for x2, x3 in combinations([v for v in source if v != x1], 2):
        for y in combinations(source, 3):
            lhs = chi(x1, x2, x3) * chi(*y)
            terms = [chi(y[0], x2, x3) * chi(x1, y[1], y[2]), chi(y[1], x2, x3) * chi(y[0], x1, y[2]),
                     chi(y[2], x2, x3) * chi(y[0], y[1], x1)]
            bad += lhs != 0 and lhs not in terms
ok(bad == 0, "basis exchange (B2') holds for all 12*55*220 reduced choices")

# ---------------------------------------------------------------- deletions and contractions
def unshift(om, v):
    return 3 * (v // 3) + (v + 3 - om % 3) % 3


total = 0
for om in range(12):
    col = lean_coordinates[om // 3]
    for t in permutations([v for v in range(12) if v != om], 3):
        d = det(*(col[unshift(om, v)] for v in t))
        if sg(d) != chi(*(source[v] for v in t)):
            raise SystemExit("FAILED: rotated deletion")
        total += 1
ok(total == 12 * 990, "Lean `deletionPoint` realizes all 12 one-element deletions (11,880 ordered triples)")
ok(all(sg(contraction[a][b][0] * contraction[a][c][1] - contraction[a][b][1] * contraction[a][c][0])
       == chi(source[a], source[b], source[c]) for a in range(12) for b in range(12) for c in range(12)),
   "Lean `contractionVectors` represent all 12 one-element contractions (1,728 ordered triples)")

# ---------------------------------------------------------------- Grassmann-Pluecker rows
group = []
for base in (lambda v: v, lambda v: rho[v]):
    for k in range(3):
        def g(v, base=base, k=k):
            v = base(v)
            for _ in range(k):
                v = tau[v]
            return v
        group.append({v: g(v) for v in source})
ok(len({tuple(g[v] for v in source) for g in group}) == 6, "the group generated by tau and rho has six elements")


def gp(labels):
    a, b, c, d, e = labels
    return [((a, b, c), (a, d, e), 1), ((a, b, d), (a, c, e), -1), ((a, b, e), (a, c, d), 1)]


note_rows = re.findall(r"\| (\d+) \| \(([\d,]+)\) \| \$\(([-+,]+)\)\$ \| \$\\lvert P_(\d)\\rvert>\\lvert P_(\d)\\rvert\$ \|", NOTE)
ok(len(note_rows) == 4, "the note's GP table has four rows")
gp_rows = []
for (anchor, others, signs, big, small), seed in zip(note_rows, CERT["gp_seeds"]):
    labels = (int(anchor), *map(int, others.split(",")))
    got = [c * chi(*t) * chi(*u) for t, u, c in gp(labels)]
    want = [1 if s == "+" else -1 for s in signs.split(",")]
    if got != want or got.count(got[int(big)]) != 1 or int(big) == int(small):
        raise SystemExit("FAILED: GP row")
    if (seed["anchor"], *seed["others"]) != labels or seed["larger_term"] != int(big) or seed["smaller_term"] != int(small):
        raise SystemExit("FAILED: certificate.json GP row")
    gp_rows.append((labels, int(big), int(small)))
ok(True, "the four GP sign patterns and comparisons of the note hold and equal certificate.json")

upper, lower, expanded, brackets = Counter(), Counter(), set(), set()
for labels, big, small in gp_rows:
    for g in group:
        terms = gp(tuple(g[v] for v in labels))
        for t, u, _ in terms:
            brackets |= {frozenset(t), frozenset(u)}
        for t in terms[big][:2]:
            upper[frozenset(t)] += 1
        for t in terms[small][:2]:
            lower[frozenset(t)] += 1
        expanded.add((frozenset({frozenset(terms[big][0]), frozenset(terms[big][1])}),
                      frozenset({frozenset(terms[small][0]), frozenset(terms[small][1])})))
ok(len(expanded) == 24 and upper == lower and len(upper) == 48 and sum(upper.values()) == 48,
   "24 unit-coefficient comparisons cancel exactly on 48 distinct brackets")
c3 = {frozenset(frozenset(p[v] for v in t) for p in group[:3]) for t in brackets}
ok(len(brackets) == 84 and len(c3) == 28, "the proof uses 84 bracket signs forming 28 C3-orbits")

orbit = lambda t: frozenset(frozenset(g[v] for v in t) for g in group)
name = {"A": (0, 2, 4), "B": (0, 2, 12), "C": (0, 3, 4), "D": (0, 3, 12), "E": (2, 4, 10), "F": (2, 3, 4), "H": (2, 10, 20)}
for letter, t in name.items():
    if not re.search(letter + r"&=X_\{\\\{" + ",".join(map(str, t)) + r"\\\}\}", NOTE):
        raise SystemExit("FAILED: the note's definition of " + letter)
orbits = {letter: orbit(t) for letter, t in name.items()}
ok(len(set(orbits.values())) == 7, "A, B, C, D, E, F, H are seven different G-orbits of triples, as defined in the note")
back = {o: letter for letter, o in orbits.items()}
relations = []
for labels, big, small in gp_rows:
    terms = gp(labels)
    left = Counter(orbit(t) for t in terms[big][:2])
    right = Counter(orbit(t) for t in terms[small][:2])
    common = left & right
    word = lambda c: "".join(sorted(back[o] for o in c.elements()))
    relations.append((word(left - common), word(right - common), sum(common.values())))
ok(relations == [("AD", "BC", 0), ("E", "F", 1), ("CH", "DE", 0), ("BF", "AH", 0)],
   "orbit products give AD>BC, E>F, CH>DE, BF>AH, with one common factor cancelled in the second row only")

# ---------------------------------------------------------------- the Lean comparisons
rot = lambda t, k: tuple(3 * (v // 3) + (v + k) % 3 for v in t)
factor = [rot(seeds[i // 3], i % 3) for i in range(84)]
ok(len({frozenset(t) for t in factor}) == 84, "the 84 Lean factors are 84 different triples")
ok({frozenset(source[v] for v in t) for t in factor} == brackets, "the Lean factors are the 84 brackets of the note's proof")
ok(all(chi(*(source[v] for v in t)) == 1 for t in factor), "every Lean factor is positive in the sign table")
template = {int(k): v for k, v in CUT["source_labels_to_template"].items()}
ok(template == index, "c3-cut.json uses the same label map as sourceLabels")
want = []
for row in CUT["forbidden_signs"]:
    a, b, c = row["triple"]
    want.append((a, b, c) if row["sign"] == 1 else (a, c, b))
ok(want == seeds, "Lean `cutSeeds` = the 28 sign requirements of c3-cut.json (negative ones with two labels swapped)")


def aligned(t, i, neg):
    f = factor[i]
    if neg:
        f = (f[0], f[2], f[1])
    return t in (f, (f[1], f[2], f[0]), (f[2], f[0], f[1]))


def matches(u, v, pair, neg):
    return (aligned(u, pair[0], False) and aligned(v, pair[1], neg)) or \
           (aligned(u, pair[0], True) and aligned(v, pair[1], not neg))


lean_rows = set()
for (a, b, c, d, e), large, small, other, neg in comparisons:
    if not (matches((a, b, d), (a, c, e), large, neg) and matches((a, b, c), (a, d, e), small, neg)
            and matches((a, b, e), (a, c, d), other, neg)):
        raise SystemExit("FAILED: a Lean comparison is not a Pluecker relation")
    T = lambda i: frozenset(source[v] for v in factor[i])
    lean_rows.add((frozenset({T(large[0]), T(large[1])}), frozenset({T(small[0]), T(small[1])})))
ok(lean_rows == expanded, "the 24 Lean comparisons are exactly the 24 expanded comparisons of the note")
side = lambda k: sorted(i for r in comparisons for i in r[k])
ok(side(1) == side(2), "the two sides of the Lean comparisons have the same factors")
cut_rows = set()
for seed in CUT["certificate_terms"]:
    labels = (seed["anchor"], *seed["other"])
    for k in range(3):
        terms = gp(tuple(source[v] for v in rot(labels, k)))
        cut_rows.add((frozenset({frozenset(terms[seed["large"]][0]), frozenset(terms[seed["large"]][1])}),
                      frozenset({frozenset(terms[seed["small"]][0]), frozenset(terms[seed["small"]][1])})))
ok(len(CUT["certificate_terms"]) == 8 and cut_rows == expanded,
   "the 8 seeds of c3-cut.json and their translates are the same 24 comparisons")
print("ALL %d CHECKS PASSED" % len(passed))
