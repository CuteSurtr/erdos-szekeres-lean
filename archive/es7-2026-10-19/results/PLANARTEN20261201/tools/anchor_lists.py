"""Recompute the data block of lean/OctagonAnchor.lean (coordinates, sign table, lists) from data/octagon-anchor.json.

    python3 -B anchor_lists.py ../data/octagon-anchor.json                          # print the block
    python3 -B anchor_lists.py ../data/octagon-anchor.json ../lean/OctagonAnchor.lean   # check that the file contains it
The lists are only data: Lean evaluates the complete enumerations in the kernel and compares.
"""
import json
import sys
from itertools import combinations

record = json.load(open(sys.argv[1]))
P = [tuple(p) for p in record["points"]]
n = len(P)
assert n == 17 and all(a[0] < b[0] for a, b in zip(P, P[1:]))


def turn(a, b, c):
    return (P[b][0] - P[a][0]) * (P[c][1] - P[a][1]) - (P[b][1] - P[a][1]) * (P[c][0] - P[a][0])


sign = {t: turn(*t) > 0 for t in combinations(range(n), 3)}
assert all(turn(*t) for t in sign)


def valid(i, j, k, l):
    x, y, z, w = sign[i, j, k], sign[i, j, l], sign[i, k, l], sign[j, k, l]
    return (x == y and z == w) or (x != z and y != w) or (y == z and x == w)


def grow(ok, points):
    lists = [()]
    for x in reversed(list(points)):
        lists = lists + [(x,) + l for l in lists if ok(x, l)]
    return lists


convex = grow(lambda x, l: all(valid(x, *t) for t in combinations(l, 3)), range(n))
cups = grow(lambda x, l: all(sign[(x,) + t] for t in combinations(l, 2)), range(n))
caps = grow(lambda x, l: not any(sign[(x,) + t] for t in combinations(l, 2)), range(n))
gon7 = [c for c in convex if len(c) >= 7]
cup7 = [c for c in cups if len(c) >= 7]
cap4 = [c for c in caps if len(c) >= 4]
assert all(len(c) == 7 for c in gon7 + cup7) and all(len(c) == 4 for c in cap4)

anchor = record["right_ending_cup"]
exterior = [i for i in range(n) if i not in anchor]
subsets = grow(lambda x, l: True, exterior)


def mask(l):
    return sum(1 << i for i in l)


def meets(l):
    return all(mask(g) & mask(anchor + list(l)) for g in gon7)


def free(l):
    return not any(mask(c) & mask(anchor + list(l)) == mask(c) for c in cap4)


pair_hits = [l for l in subsets if len(l) == 2 and meets(l)]
repairs = [l for l in subsets if meets(l) and free(l)]
table = sum(1 << (289 * i + 17 * j + k) for (i, j, k), up in sign.items() if up)


def block(name, lists):
    items = ["[" + ",".join(map(str, l)) + "]" for l in lists]
    out, cur = [], "  "
    for i, x in enumerate(items):
        y = x + ("," if i + 1 < len(items) else "")
        if len(cur) + len(y) > 112:
            out.append(cur.rstrip())
            cur = "  "
        cur += y
    out.append(cur)
    return f"def {name} : List (List ℕ) := [\n" + "\n".join(out) + "]\n"


text = ("def coords : Fin 17 → Fin 2 → ℤ :=\n  ![" + ",".join(f"![{x},{y}]" for x, y in P) + "]\n\n"
        "/-- Bit 289i+17j+k is the sign of the turn i, j, k. -/\n" f"def table : ℕ := {table}\n\n"
        + "\n".join([block("gon7", gon7), block("cap4", cap4), block("cup7", cup7), block("pairHits", pair_hits),
                     block("repairLists", repairs)]))
if len(sys.argv) > 2:
    ok = text.strip() in open(sys.argv[2]).read()
    print(f"{len(gon7)} heptagons, {len(cap4)} four-caps, {len(cup7)} seven-cups, {len(pair_hits)} pairs, {len(repairs)} repairs;",
          "the data block is in the file" if ok else "the data block DIFFERS")
    sys.exit(not ok)
print(text)
