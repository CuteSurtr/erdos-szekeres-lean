"""Second generator of the clause file, written from the description in README.md (no code of the encoder is used).

    python3 -I gen_clauses.py [--m 11] [--out FILE] [--check FILE]

Labels 0..3m-1; R(i) = (i - m) mod 3m; the j-th point of the orbit b has the label (b - j m) mod 3m. Variables: one per
R-orbit of three-element sets, numbered in the lexicographic order of the first members, after `base` other variables.
"""
import argparse
import hashlib
import itertools


def inversions(t):
    return sum(t[i] > t[j] for i in range(3) for j in range(i + 1, 3))


class Table:
    def __init__(self, m):
        self.m, self.n = m, 3 * m
        firsts = [t for t in itertools.combinations(range(self.n), 3) if min(tuple(sorted(c)) for c in self.copies(t)) == t]
        self.base = len(firsts) + m + self.n * (self.n - 1)          # C variables, s variables, inv and B variables
        self.firsts = firsts
        self.var = {t: self.base + 1 + k for k, t in enumerate(firsts)}

    def copies(self, t):
        """The three rotated copies of an ordered triple."""
        return [tuple((x + w * self.m) % self.n for x in t) for w in range(3)]

    def literal(self, x, y, z):
        """The literal "x, y, z is counterclockwise"."""
        best = min(self.copies((x, y, z)), key=lambda c: tuple(sorted(c)))
        v = self.var[tuple(sorted(best))]
        return -v if inversions(best) % 2 else v

    def clauses(self):
        m, n = self.m, self.n
        for a, b, c in itertools.combinations(range(m), 3):
            for s in range(3):
                lits = [self.literal(a, (b - j * m) % n, (c - (s - j) % 3 * m) % n) for j in range(3)]
                yield lits
                yield [-x for x in lits]


def text(m):
    return "".join(" ".join(map(str, c)) + " 0\n" for c in Table(m).clauses())


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--m", type=int, default=11)
    ap.add_argument("--out")
    ap.add_argument("--check")
    a = ap.parse_args()
    t = text(a.m).encode()
    print(f"m = {a.m}: {t.count(bytes([10]))} clauses, {len(t)} bytes, SHA-256 {hashlib.sha256(t).hexdigest()}")
    if a.out:
        with open(a.out, "wb") as f:
            f.write(t)
    if a.check:
        with open(a.check, "rb") as f:
            same = f.read() == t
        print("identical to the file" if same else "DIFFERENT FROM THE FILE")
        raise SystemExit(0 if same else 1)


if __name__ == "__main__":
    main()
