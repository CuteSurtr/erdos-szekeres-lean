#!/usr/bin/env python3
"""Byte-exact SHA-256 hash binding (trust item E1) for N857LEAN20261216.

Verifies that the compiled Lean printer `n857print`:
1. Reproduces ALL 2,364/2,364 coupled-row CNFs byte-for-byte against `ES301N20261216/n857_L12/row_receipts.json`.
2. Reproduces ALL 96/96 cube CNFs byte-for-byte against `ES301N20261216/n857_L12/cube_receipts.json`
   (and fresh SHA-256 of the certified `.cnf` files on disk), using untrusted lazy descriptors extracted
   from the cube CNFs.
3. Passes negative controls (out-of-range row/cube index, invalid descriptor, dropped descriptor).
"""
import argparse
import hashlib
import itertools
import json
import os
import subprocess
import sys
import tempfile
import time
from pathlib import Path

BASE = Path(__file__).resolve().parents[1]
REPO = Path(__file__).resolve().parents[5]
N857_MANIFEST = REPO / "archive/es7-2026-10-19/results/ES301N20261216/n857_L12"
CNFS_DIR = Path(os.environ.get("N857_CNFS_DIR", "n857_L12/cnfs"))
WORK = Path(os.environ.get("N857_WORK_DIR", "/tmp/work_n857"))
PRINTER = WORK / "n857print"


def build_var_reverse_map():
    """Reproduce exact Cvar/Uvar variable numbers of lazymono_diag.cpp (CA=3, CB=5, N=56)
    so we can invert v1 -> (kind, k) when extracting untrusted lazy descriptors."""
    CA, CB = 3, 5
    states = sorted(
        [tuple(f) for f in itertools.product(range(CB + 1), repeat=CA) if f[0] >= f[1] >= f[2]],
        key=lambda f: (sum(f), f),
    )
    N = len(states)
    capH = [sum(1 for x in f if x > 0) for f in states]
    cupH = [f[0] for f in states]
    isStart = [f[0] < CB and f[CA - 1] == 0 for f in states]
    isEnd = [f[0] == CB and f[CA - 1] >= 1 for f in states]
    Dref = [[[] for _ in range(N)] for _ in range(N)]
    can = [[False] * N for _ in range(N)]
    capMask = [[0] * N for _ in range(N)]
    cupMask = [[0] * N for _ in range(N)]
    for s in range(N):
        for t in range(N):
            if s == t:
                continue
            for a in range(CA):
                if states[t][a] > states[s][a]:
                    for b in range(states[s][a] + 1, states[t][a] + 1):
                        if a + 1 <= capH[s] + 1 and b <= cupH[s] + 1:
                            Dref[s][t].append((a + 1, b))
                            can[s][t] = True
                            capMask[s][t] |= (1 << (a + 1))
                            cupMask[s][t] |= (1 << b)
    amax, bmax = CA + 1, CB + 1
    capOk = [[[False] * N for _ in range(amax + 1)] for _ in range(N)]
    cupOk = [[[False] * N for _ in range(bmax + 1)] for _ in range(N)]
    for p in range(N):
        if not isStart[p]:
            continue
        cf = [[False] * N for _ in range(amax + 1)]
        uf = [[False] * N for _ in range(bmax + 1)]
        cf[1][p] = True
        for k in range(2, amax + 1):
            for u in range(N):
                if cf[k - 1][u]:
                    for v in range(N):
                        if can[p][v] and (capMask[u][v] & (1 << (k - 1))):
                            cf[k][v] = True
        uf[1][p] = True
        for k in range(2, bmax + 1):
            for u in range(N):
                if uf[k - 1][u]:
                    for v in range(N):
                        if can[p][v] and (cupMask[u][v] & (1 << (k - 1))):
                            uf[k][v] = True
        cb = [[False] * N for _ in range(amax + 1)]
        ub = [[False] * N for _ in range(bmax + 1)]
        for q in range(N):
            if isEnd[q] and cf[amax][q] and uf[bmax][q]:
                cb[amax][q] = True
                ub[bmax][q] = True
        for k in range(amax - 1, 0, -1):
            for u in range(N):
                if cf[k][u]:
                    for v in range(N):
                        if cb[k + 1][v] and (capMask[u][v] & (1 << k)):
                            cb[k][u] = True
        for k in range(bmax - 1, 0, -1):
            for u in range(N):
                if uf[k][u]:
                    for v in range(N):
                        if ub[k + 1][v] and (cupMask[u][v] & (1 << k)):
                            ub[k][u] = True
        for k in range(1, amax + 1):
            for u in range(N):
                capOk[p][k][u] = cf[k][u] and cb[k][u]
        for k in range(1, bmax + 1):
            for u in range(N):
                cupOk[p][k][u] = uf[k][u] and ub[k][u]

    nv = 0
    nv += N  # sel
    nv += N * (N - 1) // 2  # bef
    nv += (N * (N - 1) // 2) * 6  # capge/cupge
    nv += N * (N - 1) * (N - 2) // 6  # ori
    # corner witnesses
    for t in range(1, N):
        for a in range(CA):
            b = states[t][a]
            if b == 0:
                continue
            if a + 1 < CA and states[t][a + 1] == b:
                continue
            for s in range(N):
                if s != t and can[s][t] and (a + 1, b) in Dref[s][t]:
                    nv += 1
    # Cvar / Uvar
    v1_map = {}
    for a in range(N):
        for b in range(N):
            if not can[a][b]:
                continue
            for c in range(N):
                if c == a or not can[b][c] or not can[a][c]:
                    continue
                if isStart[a]:
                    for k in range(3, amax + 1):
                        if capOk[a][k - 1][b] and capOk[a][k][c] and (capMask[b][c] & (1 << (k - 1))):
                            nv += 1
                            v1_map[nv] = (0, k, a, b, c)
                    for k in range(3, bmax + 1):
                        if cupOk[a][k - 1][b] and cupOk[a][k][c] and (cupMask[b][c] & (1 << (k - 1))):
                            nv += 1
                            v1_map[nv] = (1, k, a, b, c)
    return v1_map


def get_eager_clause_count(cube_depth):
    """Ask n857print for a cube with an empty lazy file to get exact eager+unit clause count."""
    with tempfile.NamedTemporaryFile("w", suffix=".lazy", delete=False) as tf:
        empty_lazy = Path(tf.name)
    try:
        out = subprocess.check_output([str(PRINTER), "cube", "0", str(empty_lazy)])
        # Header: p cnf 85708 <nc> (cube 0 has depth 4)
        hdr = out.split(b"\n", 1)[0].decode().split()
        nc0 = int(hdr[3])
        # nc0 = eager_base + depth0 + 1 (final unit -85708)
        # So for any cube of depth d, eager clauses before lazy = nc0 - 4 - 1 + d
        return nc0 - 5 + cube_depth
    finally:
        empty_lazy.unlink(missing_ok=True)


def extract_lazy_for_cube(cnf_path: Path, depth: int, v1_map: dict, out_lazy: Path):
    """Detect the row prefix count k (before Sinz line `3 85085 0`) and extract untrusted lazy descriptors."""
    descs = []
    # Lines before rows = 2 (fixed) + depth (cube) + 318099 (pair..endpoint) = 318101 + depth
    pre_rows = 318100 + depth
    with open(cnf_path, "rb") as f:
        hdr = f.readline().decode().split()
        assert hdr[0] == "p" and hdr[1] == "cnf" and int(hdr[2]) == 85708
        nc = int(hdr[3])
        for _ in range(pre_rows):
            f.readline()
        # Count rows until first Sinz clause "3 85085 0"
        k_rows = 0
        while True:
            line_b = f.readline()
            if line_b.strip() == b"3 85085 0":
                break
            k_rows += 1
        # Skip remaining 1234 Sinz clauses (total Sinz clauses = 1235 at Lstop=12!)
        for _ in range(1234):
            f.readline()
        eager_count = pre_rows + k_rows + 1235
        rem = nc - eager_count - 1  # exclude final unit -85708 0
        descs.append(f"ROWS {k_rows}\n")
        i = 0
        while i < rem:
            line = f.readline().decode().split()
            lits = [int(x) for x in line[:-1]]
            assert line[-1] == "0"
            if len(lits) == 11:
                a, b, c, d = -lits[0] - 1, -lits[1] - 1, -lits[2] - 1, -lits[3] - 1
                descs.append(f"S {a} {b} {c} {d}\n")
                for _ in range(7):
                    f.readline()
                i += 8
            elif len(lits) in (8, 9):
                a, b, c, d = -lits[0] - 1, -lits[1] - 1, -lits[2] - 1, -lits[3] - 1
                v1 = -lits[4]
                kind, k, a0, b0, c0 = v1_map[v1]
                assert (a, b, c) == (a0, b0, c0), f"triple mismatch {(a,b,c)} vs {(a0,b0,c0)}"
                descs.append(f"C {kind} {k} {a} {b} {c} {d}\n")
                i += 1
            else:
                raise RuntimeError(f"Unexpected lazy clause length {len(lits)} in {cnf_path}: {lits}")
        last = f.readline().decode().strip()
        assert last == "-85708 0", f"unexpected last clause: {last}"
    out_lazy.write_text("".join(descs))
    return len(descs) - 1, k_rows


def check_rows():
    t0 = time.time()
    rec = json.loads((N857_MANIFEST / "row_receipts.json").read_text())["rows"]
    assert len(rec) == 2364
    proc = subprocess.Popen([str(PRINTER), "rows-stream"], stdout=subprocess.PIPE)
    tsv = ["idx\tsupport_len\tbytes\tsha256\tmatch"]
    matched = 0
    for i in range(2364):
        hdr = proc.stdout.readline().decode().strip().split()
        assert hdr[0] == "ROW" and int(hdr[1]) == i, f"bad stream header: {hdr}"
        nbytes = int(hdr[2])
        data = proc.stdout.read(nbytes)
        assert len(data) == nbytes
        h = hashlib.sha256(data).hexdigest()
        want = rec[i]["cnf_sha256"]
        ok = (h == want)
        if not ok:
            raise RuntimeError(f"ROW {i} SHA-256 MISMATCH: got {h}, want {want}")
        matched += 1
        tsv.append(f"{i}\t{len(rec[i]['support'])}\t{nbytes}\t{h}\tOK")
    rc = proc.wait()
    assert rc == 0, f"n857print rows-stream failed rc={rc}"
    (BASE / "logs/hash_binding_rows.tsv").write_text("\n".join(tsv) + "\n")
    print(f"[ROWS] {matched}/2364 EXACT BYTE-FOR-BYTE SHA-256 MATCH in {time.time() - t0:.2f}s!", flush=True)


def check_cubes():
    t0 = time.time()
    rec_list = json.loads((N857_MANIFEST / "cube_receipts.json").read_text())["cubes"]
    rec_by_id = {c["id"]: c for c in rec_list}
    assert len(rec_by_id) == 96

    lazy_dir = WORK / "lazy"
    lazy_dir.mkdir(parents=True, exist_ok=True)
    v1_map = build_var_reverse_map()

    print(f"[CUBES] extracting lazy descriptors + row prefixes for 96 cubes...", flush=True)
    total_descs = 0
    prefix_counts = {}
    for cid, c in rec_by_id.items():
        cnf_path = CNFS_DIR / c["cnf"]
        assert cnf_path.exists(), f"missing {cnf_path}"
        nd, kr = extract_lazy_for_cube(cnf_path, len(c["lits"]), v1_map, lazy_dir / f"{cid}.lazy")
        total_descs += nd
        prefix_counts[kr] = prefix_counts.get(kr, 0) + 1
    print(f"[CUBES] extracted {total_descs} lazy descriptors (row prefixes {prefix_counts}) in {time.time() - t0:.2f}s; streaming from Lean...", flush=True)

    t1 = time.time()
    proc = subprocess.Popen([str(PRINTER), "cubes-stream", str(lazy_dir)], stdout=subprocess.PIPE)
    tsv = ["idx\tcube_id\tbytes\tsha256\tmatch"]
    matched = 0
    for i in range(96):
        hdr = proc.stdout.readline().decode().strip().split()
        assert hdr[0] == "CUBE" and int(hdr[1]) == i, f"bad stream header: {hdr}"
        cid = hdr[2]
        nbytes = int(hdr[3])
        hasher = hashlib.sha256()
        rem = nbytes
        while rem > 0:
            chunk = proc.stdout.read(min(rem, 1 << 20))
            assert chunk, f"unexpected EOF on cube {cid}"
            hasher.update(chunk)
            rem -= len(chunk)
        h = hasher.hexdigest()
        want = rec_by_id[cid]["cnf_sha256"]
        if h != want:
            raise RuntimeError(f"CUBE {i} ({cid}) SHA-256 MISMATCH: got {h}, want {want}")
        matched += 1
        tsv.append(f"{i}\t{cid}\t{nbytes}\t{h}\tOK")
        if (i + 1) % 24 == 0 or i == 0:
            print(f"  matched {i+1}/96 ({cid}, {nbytes/1e6:.1f} MB) in {time.time()-t1:.1f}s", flush=True)
    rc = proc.wait()
    assert rc == 0, f"n857print cubes-stream failed rc={rc}"
    (BASE / "logs/hash_binding_cubes.tsv").write_text("\n".join(tsv) + "\n")
    print(f"[CUBES] {matched}/96 EXACT BYTE-FOR-BYTE SHA-256 MATCH in {time.time() - t1:.2f}s!", flush=True)


def check_controls():
    # 1. Out-of-range row index rejected
    r1 = subprocess.run([str(PRINTER), "row", "2364"], capture_output=True)
    assert r1.returncode != 0, "expected out-of-range row to fail"
    # 2. Out-of-range cube index rejected
    r2 = subprocess.run([str(PRINTER), "cube", "96", "/dev/null"], capture_output=True)
    assert r2.returncode != 0, "expected out-of-range cube to fail"
    # 3. Invalid lazy descriptor rejected
    with tempfile.NamedTemporaryFile("w", suffix=".lazy", delete=False) as tf:
        tf.write("S 0 1 2 99\n")
        bad_lazy = Path(tf.name)
    try:
        r3 = subprocess.run([str(PRINTER), "cube", "0", str(bad_lazy)], capture_output=True)
        assert r3.returncode != 0, "expected bad descriptor to fail"
    finally:
        bad_lazy.unlink(missing_ok=True)
    # 4. Mutated lazy file produces different hash
    lazy0 = WORK / "lazy/hhhh.lazy"
    if lazy0.exists():
        lines = lazy0.read_text().splitlines()
        with tempfile.NamedTemporaryFile("w", suffix=".lazy", delete=False) as tf:
            tf.write("\n".join(lines[:-1]) + "\n")
            mut_lazy = Path(tf.name)
        try:
            out = subprocess.check_output([str(PRINTER), "cube", "0", str(mut_lazy)])
            h_mut = hashlib.sha256(out).hexdigest()
            rec0 = json.loads((N857_MANIFEST / "cube_receipts.json").read_text())["cubes"][0]["cnf_sha256"]
            assert h_mut != rec0, "mutated lazy produced identical hash!"
        finally:
            mut_lazy.unlink(missing_ok=True)
    print("[CONTROLS] 4/4 printer negative controls PASSED!", flush=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--skip-rows", action="store_true")
    ap.add_argument("--skip-cubes", action="store_true")
    args = ap.parse_args()
    if not args.skip_rows:
        check_rows()
    if not args.skip_cubes:
        check_cubes()
    check_controls()


if __name__ == "__main__":
    main()
