"""Derive a geometric witness for every possible local phase order of each archived angular clause."""
import argparse
from itertools import combinations, product
import json
from pathlib import Path

import encoder_b_rows as rows

ORDERS = list(product(range(3), repeat=3))


def witness(clause, vertices, rank, phase, turns):
    layers = [v // 6 for v in vertices]
    for i, j in product(range(3), repeat=2):
        if ((rank[i] == rank[j]) != (layers[i] == layers[j]) or
                layers[i] == 0 and layers[j] != 0 and rank[i] >= rank[j]):
            return 0
    for i, j in product(range(3), repeat=2):
        if 0 < layers[i] < layers[j]:
            bit = phase[layers[i], layers[j]] * (1 if rank[i] < rank[j] else -1)
            if bit in clause:
                return 1 + 3 * i + j
    keys = [4 * (v % 6) + rank[i] for i, v in enumerate(vertices)]
    circle = sorted(range(3), key=keys.__getitem__)
    gaps = [(keys[circle[(i + 1) % 3]] - keys[circle[i]]) % 24 for i in range(3)]
    if min(gaps) == 0 or sum(gaps) != 24:
        raise ValueError("Distinct vertices did not define three circular directions")
    if max(gaps) < 12:
        rays = circle
    elif max(gaps) > 12:
        start = (gaps.index(max(gaps)) + 1) % 3
        rays = circle[start:] + [v + 3 for v in circle[:start]]
        a, b, c = (x % 3 for x in rays)
        if layers[b] > min(layers[a], layers[c]):
            raise ValueError("The middle vertex is not on an outer ring")
    else:
        raise ValueError("No strict half-circle witness for this rank")
    a, b, c = (vertices[x % 3] for x in rays)
    if turns[rows.offset(a, b, c)] not in clause:
        raise ValueError("The derived positive turn is absent from the archived row")
    return 10 + (rays[0] * 6 + rays[1]) * 6 + rays[2]


def check(base, map_file, evidence):
    if rows.sha(base) != rows.BASE_SHA or rows.sha(map_file) != rows.MAP_SHA:
        raise ValueError("The original formula or orientation map differs")
    turns, reps = rows.signed_orbits(json.loads(map_file.read_bytes()))
    phase = {key: v for v, key in enumerate(combinations(range(1, 11), 2), start=1)}
    output = evidence / "AngularWitnesses.txt"
    counts = {"inconsistent": 0, "phase_literal": 0, "positive_turn": 0}
    controls = {}
    with base.open("rb") as original, output.open("w") as out:
        for _ in range(241):
            next(original)
        for index in range(10087):
            line = list(map(int, next(original).split()))
            clause = line[:-1]
            if line[-1] != 0 or not 46 <= abs(clause[-1]) <= 7679:
                raise ValueError(f"Missing orientation literal on angular row {index}")
            vertices = reps[abs(clause[-1]) - 46]
            controls.setdefault("unit" if len(clause) == 1 else "conditional", index)
            codes = [rows.offset(*vertices)]
            for order in ORDERS:
                code = witness(clause, vertices, order, phase, turns)
                counts["inconsistent" if code == 0 else "phase_literal" if code < 10 else "positive_turn"] += 1
                codes.append(code)
            if index:
                out.write(" ")
            out.write(" ".join(map(str, codes)))
    return dict(rows=10087, slots_per_row=27, witness_sha256=rows.sha(output), controls=controls, **counts)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path)
    parser.add_argument("mapping", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    print(json.dumps(check(args.base, args.mapping, args.output), indent=2))
