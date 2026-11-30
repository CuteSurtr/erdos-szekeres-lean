"""Second generator of the 18 formulas, written from the definitions in SmallDeletion.lean, DeletionSystems.lean and
TripleSystems.lean (plain Python, no Lean). It prints DIMACS text; for every case in cases.tsv the bytes must have
the SHA-256 of the file printed by the Lean program. This cross-checks the Lean interpreter run that printed the files.

    python3 -B gen_cnf.py --check ../certificates/cases.tsv      # recompute all hashes
    python3 -B gen_cnf.py triple 11 out.cnf                      # write one file
"""
import hashlib
import sys
from itertools import combinations


# ---- SmallDeletion -------------------------------------------------------------------------------------------
def npair(a, b):
    """Nat.pair"""
    return b * b + a if a < b else a * a + a + b


def turn_code(a, b, c):
    return 3 * npair(npair(a, b), c) + 0


def bad_code(q):
    a, b, c, d = q
    return 3 * npair(npair(a, b), npair(c, d)) + 1


def pair_code(v, w):
    return 3 * npair(v, w) + 2


def packet_valid(a, b, c, d):
    return (a != c or a == b) and (a != d or (a == b and a == c)) and (b != d or b == c)


def quad_convex(x, y, z, w):
    return (x == y and z == w) or (x != z and y != w) or (y == z and x == w)


def small_clauses(n):
    quads = list(combinations(range(n), 4))           # lexicographic, as in quads
    for a, b, c, d in quads:
        slots = [turn_code(a, b, c), turn_code(a, b, d), turn_code(a, c, d), turn_code(b, c, d), bad_code((a, b, c, d))]
        for m in range(32):
            bits = [bool(m >> j & 1) for j in range(5)]
            s = bits[:4]
            if packet_valid(*s) and (bits[4] == (not quad_convex(*s))):
                continue
            yield [(k, not v) for k, v in zip(slots, bits)]
    for v in range(n):
        away = [q for q in quads if v not in q]
        others = [w for w in range(n) if w != v]
        yield [(bad_code(q), True) for q in away]
        yield [(pair_code(v, w), True) for w in others]
        for w in others:
            for q in away:
                if w not in q:
                    yield [(pair_code(v, w), False), (bad_code(q), False)]


# ---- subsets in increasing order of their bit masks ------------------------------------------------------------
def mask(s):
    return sum(1 << i for i in s)


def subsets(s, k):
    return sorted(combinations(sorted(s), k), key=mask)


# ---- DeletionSystems -------------------------------------------------------------------------------------------
def deletion_clauses(n):
    full = range(n)
    bad = lambda q: 2 * mask(q)
    pair = lambda t: 2 * mask(t) + 1
    for v in full:
        others = [x for x in full if x != v]
        yield [(bad(q), True) for q in subsets(others, 4)]
        yield [(pair(t), True) for t in subsets(full, 2) if v in t]
        for b in subsets(others, 4):
            yield [(pair((v, w)), False) for w in b]
    for t in subsets(full, 2):
        for q in subsets([x for x in full if x not in t], 4):
            yield [(pair(t), False), (bad(q), False)]
    for five in subsets(full, 5):
        children = subsets(five, 4)
        for q in children:
            yield [(bad(q), False)] + [(bad(r), True) for r in children if r != q]


# ---- TripleSystems ---------------------------------------------------------------------------------------------
def triple_clauses(n):
    full = list(range(n))
    front = [i for i in full if i < 6]
    bad = lambda q: 4 * mask(q)
    take = lambda t: 4 * mask(t) + 1
    near = lambda e: 4 * mask(e) + 2
    triples = [t for t in subsets(full, 3) if sum(i < 6 for i in t) >= 2]
    need = lambda s: [(bad(q), True) for q in subsets(s, 4)]
    # required
    for a in subsets(full, 2):
        yield need([x for x in full if x not in a])
    for f in subsets(front, 5):
        yield need(f)
    for x in full:
        yield [(take(t), True) for t in triples if x in t]
    # geometryRules
    for five in subsets(full, 5):
        children = subsets(five, 4)
        for q in children:
            yield [(bad(q), False)] + [(bad(r), True) for r in children if r != q]
    for t in triples:
        for q in subsets([x for x in full if x not in t], 4):
            yield [(take(t), False), (bad(q), False)]
        for e in subsets(t, 2):
            yield [(take(t), False), (near(e), True)]
    # incidenceRules
    for a in front:
        for s in subsets([x for x in full if x != a], 7):
            yield [(near((a, x)), False) for x in s]
    back = [x for x in full if x not in front]
    for a in subsets(front, 2):
        for s in subsets(back, 4):
            yield [(take(a + (x,)), False) for x in s]


FAMILIES = {"small": small_clauses, "deletion": deletion_clauses, "triple": triple_clauses}


def text(family, n):
    clauses = list(FAMILIES[family](n))
    top = max((k for c in clauses for k, _ in c), default=-1) + 1
    rows = [f"p cnf {top} {len(clauses)}"]
    for c in clauses:
        rows.append(" ".join([("" if b else "-") + str(k + 1) for k, b in c] + ["0"]))
    return ("\n".join(rows) + "\n").encode()


def main():
    if sys.argv[1] == "--check":
        bad = 0
        for line in open(sys.argv[2]).read().splitlines()[1:]:
            name, _, n, _, _, expected = line.split("\t")
            family = name.rstrip("0123456789")
            got = hashlib.sha256(text(family, int(n))).hexdigest()
            bad += got != expected
            print(name, got, "identical" if got == expected else "DIFFERENT")
        print("all identical" if not bad else f"{bad} DIFFERENT")
        sys.exit(bad != 0)
    family, n, out = sys.argv[1:4]
    open(out, "wb").write(text(family, int(n)))


if __name__ == "__main__":
    main()
