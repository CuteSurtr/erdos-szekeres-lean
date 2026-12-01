"""The stored combinatorial models of the C3 encoding (archive/es7-2026-10-19/results/C3a/models/*.json of the public
repository) are tested against the clauses. That they are solutions of the encoding is a statement of the older records and is not
checked here; checked are the completeness of the sign tables, their invariance under the rotation of the labels and the phases.
Three models violate clauses; for these the three signs used in lean/OrbitNAE/Models.lean are checked as well.

    python3 -I check_models.py MODEL_DIR
"""
import hashlib
import itertools
import json
import sys
from pathlib import Path

# file: (SHA-256, number of monochromatic phases, the three label triples of Models.lean, their sign)
WITNESS = {
    "model_m9_k7.json": ("ff29332333f809be702c0b4b141bbd322eb085084e090c727966535df0d14df4", 5,
                         [(0, 1, 2), (0, 19, 11), (0, 10, 20)], 1),
    "model_m10_k7.json": ("1ba1e9f0a5dfc0292409d38976088676649e7ef8ac03b814ab32cfd47cad3bc2", 7,
                          [(0, 5, 29), (0, 25, 9), (0, 15, 19)], 1),
    "model_m10_k7_conv.json": ("9e80a770c80ad80ffef0228902b2a16f81b5e9cac353ea16d1b1fb21245e490f", 3,
                               [(1, 3, 5), (1, 23, 15), (1, 13, 25)], -1),
}


def main():
    seen = 0
    for path in sorted(Path(sys.argv[1]).glob("*.json")):
        raw = path.read_bytes()
        d = json.loads(raw)
        m, sigma = d["report"]["m"], d["sigma"]
        n = 3 * m
        table = {tuple(t[:3]): t[3] for t in d["chi_prime"]}

        def orient(t):
            parity = (-1) ** sum(t[i] > t[j] for i in range(3) for j in range(i + 1, 3))
            return parity * table[tuple(sorted(t))] * (-1) ** sum(sigma[i] for i in t)

        # the sign table is complete and invariant under the label map R
        for t in itertools.combinations(range(n), 3):
            assert orient(t) in (1, -1) and orient(t) == orient(tuple((i - m) % n for i in t))
        bad = tested = 0
        for a, b, c in itertools.combinations(range(m), 3):
            for s in range(3):
                signs = {orient((a, (b - j * m) % n, (c - (s - j) % 3 * m) % n)) for j in range(3)}
                tested += 1
                bad += len(signs) == 1
        note = ""
        if path.name in WITNESS:
            sha, count, triples, sign = WITNESS[path.name]
            assert hashlib.sha256(raw).hexdigest() == sha and bad == count and all(orient(t) == sign for t in triples)
            note = f", the signs of {triples} are all {'+' if sign > 0 else '-'}"
            seen += 1
        else:
            assert bad == 0, path.name
        print(f"{path.name}: m = {m}, {tested} phases, {bad} monochromatic{note}")
    assert seen == len(WITNESS)


if __name__ == "__main__":
    main()
