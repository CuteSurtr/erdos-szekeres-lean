"""Comparison with the encoder c3cnf.py of the public repository (archive/es7-2026-10-19/results/C3a/c3cnf.py,
SHA-256 cf73093932ef3914c33e7e909e6cf4f97f6b0b0ac30997d2050afa9508e53b3a).

    python3 -B compare_encoder.py ENCODER.py [--table TABLE.txt] [--check CLAUSES]

1. For m = 2..12 the literal of every ordered triple of different labels is the same in the encoder (C3Enc.ccw) and in
   gen_clauses.py. 2. The clause text written with the encoder's literals for m = 11 equals the clause file. 3. With --table:
   the table printed by PrintTable.lean (the Lean definition `OrbitNAE.ccw 11`) equals the encoder on all ordered triples.
"""
import argparse
import hashlib
import itertools
import sys
import types
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gen_clauses

PIN = "cf73093932ef3914c33e7e909e6cf4f97f6b0b0ac30997d2050afa9508e53b3a"


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("encoder")
    ap.add_argument("--table")
    ap.add_argument("--check")
    a = ap.parse_args()
    src = Path(a.encoder).read_bytes()
    assert hashlib.sha256(src).hexdigest() == PIN, "not the pinned encoder"
    mod = types.ModuleType("c3cnf")
    exec(compile(src, "c3cnf.py", "exec"), mod.__dict__)
    total = 0
    for m in range(2, 13):
        enc, tab = mod.C3Enc(m, 7), gen_clauses.Table(m)           # __init__ numbers the variables, build() is not called
        assert len(tab.firsts) == enc.nC
        for t in itertools.permutations(range(3 * m), 3):
            assert enc.ccw(*t) == tab.literal(*t), (m, t)
            total += 1
    print(f"1. literals of {total} ordered triples for m = 2..12: the same in the encoder and in gen_clauses.py")
    m = 11
    enc = mod.C3Enc(m, 7)
    out = []
    for x, y, z in itertools.combinations(range(m), 3):
        for s in range(3):
            lits = [enc.ccw(x, (y - j * m) % (3 * m), (z - (s - j) % 3 * m) % (3 * m)) for j in range(3)]
            out += [lits, [-l for l in lits]]
    text = "".join(" ".join(map(str, c)) + " 0\n" for c in out).encode()
    print(f"2. clause text with the encoder's literals, m = 11: {len(out)} clauses, SHA-256 {hashlib.sha256(text).hexdigest()}")
    if a.check:
        assert Path(a.check).read_bytes() == text, "clause file differs"
        print("   identical to the clause file")
    if a.table:
        lines = Path(a.table).read_text().split("\n")
        rows = [tuple(map(int, l.split())) for l in lines if l.strip()]
        trip = list(itertools.permutations(range(33), 3))
        assert [r[:3] for r in rows] == trip, "unexpected triples in the table"
        bad = sum(enc.ccw(*r[:3]) != r[3] for r in rows)
        print(f"3. Lean table: {len(rows)} ordered triples, {bad} differences from the encoder")
        assert bad == 0


if __name__ == "__main__":
    main()
