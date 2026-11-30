"""Export the central-34 orientation table and witnesses for its final DIMACS clauses."""
from argparse import ArgumentParser
from collections import deque
from hashlib import sha256
from itertools import combinations, product
import json
from pathlib import Path
from tempfile import TemporaryDirectory

from zcnf import ZEncoding


def number(triple):
    a, b, c = triple
    return (a * 35 + b) * 35 + c


def move(triple, op):
    a, b, c = triple
    if op == 1:
        return b, a, c
    if op == 2:
        return a, c, b
    if op == 3:
        return tuple(34 if x == 34 else x ^ 1 for x in triple)
    if b != 34:
        if a == 34:
            return b ^ 1, b, c
        if a == b ^ 1:
            return 34, b, c
    return triple


def write_numbers(path, numbers):
    path.write_text("".join(str(n) + "\n" for n in numbers))


def tables(enc, out):
    roots = [None] * enc.nX
    for triple, (var, _) in enc.tv.items():
        roots[var - 1] = enc._find(triple)[0]
    rows = [0] * 35**3
    depth = 0
    for var, root in enumerate(roots, 1):
        todo = deque([(root, False, 0, 0)])
        seen = set()
        while todo:
            t, flipped, code, count = todo.popleft()
            if t in seen:
                continue
            seen.add(t)
            if enc.lit(*t) != (-var if flipped else var):
                raise ValueError(f"Incorrect geometric path for {t}")
            pos = number(t)
            if rows[pos]:
                raise ValueError("Overlapping orientation classes")
            rows[pos] = code * 8192 + 2 * var + int(flipped)
            depth = max(depth, count)
            for op in range(1, 5):
                nxt = move(t, op)
                if nxt not in seen:
                    todo.append((nxt, flipped ^ (op in (1, 2)), op + 5 * code, count + 1))
    for t in product(range(35), repeat=3):
        tag = rows[number(t)] % 8192
        literal = -(tag // 2) if tag % 2 else tag // 2
        if literal != enc.lit(*t):
            raise ValueError(f"Literal differs from zcnf.py at {t}")
    if len(roots) != 2856 or sum(x != 0 for x in rows) != 39168 or depth > 12:
        raise ValueError("Unexpected orientation table dimensions")
    write_numbers(out / "roots.txt", map(number, roots))
    write_numbers(out / "paths.txt", rows)
    return depth


def main():
    here = Path(__file__).resolve().parent
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--base", type=Path, help="Verify the final clauses against the full historical base CNF")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory() as name:
        body = Path(name) / "body"
        enc = ZEncoding("rot", 17, 7, 2, body=str(body))
        depth = tables(enc, args.output)
        enc.add_sb()
        enc.sink.f.flush()
        boundary = body.stat().st_size
        enc.add_hull_sb()
        enc.sink.f.close()
        text = body.read_bytes()
    units, hull = text[:boundary], text[boundary:]
    (args.output / "symmetry.dimacs").write_bytes(units)
    (args.output / "hull.dimacs").write_bytes(hull)
    witnesses = []
    rows = iter(hull.splitlines())
    for a, b, c in combinations(range(1, 34), 3):
        for sign in (1, -1):
            lits = [-sign * enc.lit(a, b, 0), -sign * enc.lit(b, c, 0), -sign * enc.lit(c, a, 0)]
            if any(-lit in lits for lit in lits):
                continue
            actual = list(map(int, next(rows).split()))
            if actual != sorted(set(lits), key=abs) + [0]:
                raise ValueError("Incorrect witness for a hull clause")
            witnesses.append(2 * number((a, b, c)) + int(sign < 0))
    if next(rows, None) is not None or len(witnesses) != 10880 or len(units.splitlines()) != 136:
        raise ValueError("Unexpected symmetry or hull clause count")
    write_numbers(args.output / "hull-witnesses.txt", witnesses)
    if args.base:
        h = sha256()
        with args.base.open("rb") as source:
            for block in iter(lambda: source.read(4 << 20), b""):
                h.update(block)
            if h.hexdigest() != json.loads((here / "cases.json").read_text())["base_sha256"]:
                raise ValueError("The supplied base differs from the archived formula")
            source.seek(-len(text), 2)
            if source.read() != text:
                raise ValueError("The exported rows differ from the base DIMACS bytes")
    print(f"{len(enc.tv)} nonzero sorted triples, {enc.nX} variables, longest path {depth}; "
          f"{len(units.splitlines())} symmetry units and {len(witnesses)} hull clauses")


if __name__ == "__main__":
    main()
