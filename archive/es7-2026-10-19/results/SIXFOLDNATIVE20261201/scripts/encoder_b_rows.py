"""Check the signed rotation orbits, exact angular cases and every backward-chain row of historical encoder B."""
import argparse
from array import array
from collections import Counter
import hashlib
from itertools import combinations, permutations
import json
from pathlib import Path

BASE_SHA = "479e31a9e8d58d752c86b9abf02fb799c10615a7e61a88f132c49734674f37fc"
MAP_SHA = "d95551b674977b70f0f52f98c4844984e43d6f0c87c18dac1ccfbdc145a795a2"
N = 66


def sha(path):
    with path.open("rb") as source:
        return hashlib.file_digest(source, "sha256").hexdigest()


def offset(a, b, c):
    return (a * N + b) * N + c


def signed_orbits(mapping, evidence=None):
    tables = array("h", [0]) * (N ** 3)
    witnesses = array("I", [0]) * (N ** 3) if evidence is not None else None
    representatives = []
    for number, (vertices, variable) in enumerate(mapping["orb"], start=46):
        rep = tuple(6 * ring + sector for ring, sector in vertices)
        if (variable != number or len(rep) != 3 or len(set(rep)) != 3 or
                any(not (0 <= ring < 11 and 0 <= sector < 6) for ring, sector in vertices)):
            raise ValueError("Invalid orientation-variable map")
        rotations = [tuple(6 * (v // 6) + (v % 6 + delta) % 6 for v in rep) for delta in range(6)]
        if rep != min(tuple(sorted(triple)) for triple in rotations) or (representatives and representatives[-1] >= rep):
            raise ValueError("The orientation map is not in canonical orbit order")
        representatives.append(rep)
        for delta, (a, b, c) in enumerate(rotations):
            orders = ((a,b,c,variable),(b,c,a,variable),(c,a,b,variable),
                      (a,c,b,-variable),(c,b,a,-variable),(b,a,c,-variable))
            for permutation, (x, y, z, signed) in enumerate(orders):
                idx = offset(x, y, z)
                if tables[idx] not in (0, signed):
                    raise ValueError("Two rotations or permutations give incompatible signs")
                tables[idx] = signed
                if witnesses is not None and witnesses[idx] == 0:
                    witnesses[idx] = 1 + 36 * (variable - 46) + 6 * delta + permutation
    if len(representatives) != 7634 or sum(v != 0 for v in tables) != N * (N - 1) * (N - 2):
        raise ValueError("The signed orbit table does not cover every distinct ordered triple")
    if witnesses is not None:
        (evidence / "OrbitRepresentatives.txt").write_text(" ".join(str(offset(*r)) for r in representatives))
        (evidence / "RotationWitnesses.txt").write_text(" ".join(map(str, witnesses)))
    return tables, representatives


def angular_rows(reps, turns, phase_vars):
    for triple in reps:
        free = sorted({v // 6 for v in triple} - {0})
        possibilities = []
        for order in permutations(range(1, len(free) + 1)):
            rank = {0: 0, **dict(zip(free, order))}
            hypotheses = [phase_vars[i, j] * (1 if rank[i] < rank[j] else -1) for i, j in combinations(free, 2)]
            # At most three phases occur. Four integer positions per sector
            # retain their strict order and make an antipode exactly 12 positions away.
            keys = {v: 4 * (v % 6) + rank[v // 6] for v in triple}
            rays = sorted(triple, key=keys.__getitem__)
            gaps = [(keys[rays[(i + 1) % 3]] - keys[rays[i]]) % 24 for i in range(3)]
            if min(gaps) <= 0 or sum(gaps) != 24:
                raise ValueError("The three distinct ray directions did not form a circular order")
            conclusion = None
            if max(gaps) < 12:
                conclusion = turns[offset(*rays)]
            elif max(gaps) > 12 and 12 not in gaps:
                start = (gaps.index(max(gaps)) + 1) % 3
                a, b, c = [rays[(start + i) % 3] for i in range(3)]
                if b // 6 <= min(a // 6, c // 6):
                    conclusion = turns[offset(a, b, c)]
            possibilities.append((hypotheses, conclusion))
        conclusions = {conclusion for _, conclusion in possibilities}
        if len(conclusions) == 1 and None not in conclusions:
            yield (conclusions.pop(),)
        else:
            for hypotheses, conclusion in possibilities:
                if conclusion is not None:
                    yield (*(-lit for lit in hypotheses), conclusion)


def chain_rows(turns, forbidden, descriptors=None):
    variable = 7679
    def record(depth, pivot, a, b):
        if descriptors is not None:
            descriptors.append(1 + (((depth - 2) * N + pivot) * N + a) * N + b)
    for pivot in range(0, N, 6):
        vertices = range(pivot + 1, N)
        pairs = {(a, b): turns[offset(pivot, a, b)]
                 for a in vertices for b in vertices if a != b and turns[offset(pivot, a, b)] not in forbidden}
        active = {}
        for edge, literal in pairs.items():
            variable += 1
            active[edge] = variable
            record(2, pivot, *edge)
            yield 2, (variable, -literal)
        for length in range(3, 8):
            extended = {}
            for (b, c) in pairs:
                tail = active.get((b, c))
                if tail is None:
                    continue
                for a in vertices:
                    if a == c:
                        continue
                    radial = pairs.get((a, b))
                    turn = turns[offset(a, b, c)]
                    if radial is None or turn in forbidden:
                        continue
                    conditions = (-tail, -radial, -turn)
                    if length == 7:
                        yield length, conditions
                    else:
                        if (a, b) not in extended:
                            variable += 1
                            extended[a, b] = variable
                            record(length, pivot, a, b)
                        yield length, (*conditions, extended[a, b])
            active = extended
    if variable != 78059:
        raise ValueError("The final backward-chain variable differs from the historical header")


def check(base, map_file, evidence=None):
    if sha(base) != BASE_SHA or sha(map_file) != MAP_SHA:
        raise ValueError("The original formula or variable map differs")
    mapping = json.loads(map_file.read_bytes())
    phase = {pair: i for i, pair in enumerate(combinations(range(1, 11), 2), start=1)}
    if mapping["Y"] != [[a, b, v] for (a, b), v in phase.items()] or mapping["H"]:
        raise ValueError("The archived phase-variable layout differs")
    turns, reps = signed_orbits(mapping, evidence)
    counts = Counter()
    first_rows = {}
    row_number = 0
    forbidden = set()
    with base.open("rb") as archive:
        if archive.readline().split() != [b"p", b"cnf", b"78059", b"2387083"]:
            raise ValueError("Invalid historical formula header")

        def check_row(row):
            nonlocal row_number
            row_number += 1
            actual = tuple(map(int, archive.readline().split()))
            if actual != (*row, 0):
                raise ValueError(f"Historical row {row_number} was {actual}, expected {row}")
        for a, b, c in combinations(range(1, 11), 3):
            x, y, z = phase[a, b], phase[b, c], phase[a, c]
            check_row((-x, -y, z))
            check_row((x, y, -z))
        for row in angular_rows(reps, turns, phase):
            check_row(row)
            counts["angular_units" if len(row) == 1 else "conditional_angles"] += 1
            if len(row) == 1:
                forbidden.add(-row[0])
        for i, j in combinations(range(11), 2):
            for k in range(6):
                literal = turns[offset(6 * i, 6 * i + 1, 6 * j + k)]
                check_row((literal,))
                forbidden.add(-literal)
        if forbidden.intersection(-x for x in forbidden) or row_number != 10657:
            raise ValueError("Conflicting forced orientations or incorrect prefix length")
        descriptors = array("I", [0]) * 7680 if evidence is not None else None
        for length, row in chain_rows(turns, forbidden, descriptors):
            if length not in first_rows:
                first_rows[length] = row_number
            check_row(row)
            counts["chain_length_" + str(length)] += 1
        if archive.read(1) or row_number != 2387083:
            raise ValueError("The archived formula has an unexpected suffix")
    if (counts["angular_units"], counts["conditional_angles"], sum(counts["chain_length_" + str(n)] for n in range(2, 8))) != (2347, 7740, 2376426):
        raise ValueError("The independently decoded angular and chain dimensions differ")
    if descriptors is not None:
        if len(descriptors) != 78060 or any(code == 0 for code in descriptors[7680:]):
            raise ValueError("A historical chain variable has no description")
        (evidence / "BackwardVariables.txt").write_text(" ".join(map(str, descriptors)))
    return dict(formula_sha256=BASE_SHA, variable_map_sha256=MAP_SHA, original_rows=row_number,
                variables=78059, unordered_triples=N*(N-1)*(N-2)//6, rotation_orbits=len(reps),
                phase_rows=240, nesting_rows=330, signed_ordered_triples=N*(N-1)*(N-2),
                first_chain_row_zero_based=first_rows, **counts)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path)
    parser.add_argument("map_file", type=Path)
    args = parser.parse_args()
    print(json.dumps(check(args.base, args.map_file), indent=2))
