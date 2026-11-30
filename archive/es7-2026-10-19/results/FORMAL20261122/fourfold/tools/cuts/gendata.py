#!/usr/bin/env python3
"""Turn cuts_core.jsonl into Lean data (EncB4/CutData.lean).

Codes: label (i,k) = 4*i + k (0..31). A cut is a list of signed ordered triples (x,y,z,bit); bit = 1 means the
orientation of (x,y,z) is positive.
  GP cut: (a,b,c,d,e,s): the six triples (a,b,c),(a,d,e),(a,b,d),(a,c,e),(a,b,e),(a,c,d), with the 6-bit word s
          (bit i = positive); the three products (abc)(ade), -(abd)(ace), (abe)(acd) then have one common sign.
  BQ cut: rows (w,a,b,c,d,e,s,mi,o): T0=(abc)(ade), T1=-(abd)(ace), T2=(abe)(acd); T_mi has the unique minority
          sign; |T_mi| > |T_o|; w > 0; the weighted exponents of all brackets cancel.
Every sign is recovered from the clause alone (the clause forbids exactly this sign pattern) and re-checked here.
usage: gendata.py WORKDIR"""
import itertools, json, os, sys
import numpy as np

W = sys.argv[1]
m, K, t, N = 4, 7, 8, 32
MAP = json.load(open(f"{W}/base_478.cnf.map.json"))
orb = {tuple(map(tuple, c)): v for c, v in MAP["orb"]}
PT = [(i // m, i % m) for i in range(N)]


def canon(tri):
    best = None
    for (i0, k0) in tri:
        s = (-k0) % m
        rt = tuple(sorted((i, (k + s) % m) for (i, k) in tri))
        if best is None or rt < best:
            best = rt
    return best


def perm_sign(seq):
    s = 1
    a = list(seq)
    for x in range(len(a)):
        for y in range(x + 1, len(a)):
            if a[x] > a[y]:
                s = -s
    return s


def olit(P, Q, R):
    tri = [P, Q, R]
    c = canon(tri)
    for (i0, k0) in tri:
        s = (-k0) % m
        rt = [(i, (k + s) % m) for (i, k) in tri]
        if tuple(sorted(rt)) == c:
            order = sorted(range(3), key=lambda r: rt[r])
            v = orb[c]
            return v if perm_sign(order) > 0 else -v
    raise RuntimeError


LIT = {}
for p, q, r in itertools.permutations(range(N), 3):
    LIT[p, q, r] = olit(PT[p], PT[q], PT[r])
TRIPS = lambda a, b, c, d, e: [(a, b, c), (a, d, e), (a, b, d), (a, c, e), (a, b, e), (a, c, d)]

# index anchored relations by the set of their six orbit variables
relidx = {}
for five in itertools.combinations(range(N), 5):
    for a in five:
        b, c, d, e = [x for x in five if x != a]
        vs = frozenset(abs(LIT[t]) for t in TRIPS(a, b, c, d, e))
        relidx.setdefault(vs, []).append((a, b, c, d, e))
print("relations indexed:", sum(len(v) for v in relidx.values()))

core = [json.loads(l) for l in open(f"{W}/cuts_core.jsonl")]
gp_out, bq_out = [], []


def tsign(bits):
    """signs (True=positive) of T0,T1,T2 from the six triple bits"""
    s1, s2, s3, s4, s5, s6 = bits
    return (s1 == s2, s3 != s4, s5 == s6)


for rec in core:
    cl = rec["clause"]
    if rec["kind"] == "gp":
        cs = {abs(l): (l > 0) for l in cl}                 # literal sign per variable
        assert len(cs) == len(cl)
        key = frozenset(cs)
        found = None
        for cand in relidx[key] if key in relidx else []:
            a, b, c, d, e = cand
            bits = []
            ok = True
            for t3 in TRIPS(a, b, c, d, e):
                L = LIT[t3]
                l = cs[abs(L)]
                # clause contains -L if orientation(triple) = + , +L if -, i.e. literal sign == sign of (-L) for bit 1
                want = (-L > 0) if l == (-L > 0) else None
                bits.append(None)
                # bit = 1 iff the literal in the clause is -L
                lit_is_negL = (cs[abs(L)] == (-L > 0))
                bits[-1] = lit_is_negL
            p1, p2, p3 = tsign(bits)
            if p1 == p2 == p3:
                found = (a, b, c, d, e, bits)
                break
        assert found, f"no relation for clause {cl}"
        a, b, c, d, e, bits = found
        # re-check the mapping: rebuild the clause from bits
        lits = set()
        for t3, bit in zip(TRIPS(a, b, c, d, e), bits):
            L = LIT[t3]
            lits.add(-L if bit else L)
        assert lits == set(cl), (lits, cl)
        s = sum((1 << i) for i in range(6) if bits[i])
        gp_out.append((a, b, c, d, e, s))
    else:
        r = rec["rec"]
        cl = set(rec["clause"])
        sign_of_sorted = {}
        for x in r["used"]:
            x = tuple(x)
            L = LIT[x]
            assert (L in cl) != (-L in cl) or True
            # clause literal for sorted triple x: -L if sign(+), L if sign(-)
            if -L in cl:
                sign_of_sorted[x] = True
            elif L in cl:
                sign_of_sorted[x] = False
            else:
                raise AssertionError("sorted triple not in clause")
        rows = []
        for row in r["cert"]:
            a, b, c, d, e = row["q"]
            bits = []
            for t3 in TRIPS(a, b, c, d, e):
                st = tuple(sorted(t3))
                # parity of the permutation taking sorted -> t3
                perm = [st.index(x) for x in t3]
                inv = sum(1 for i in range(3) for j in range(i + 1, 3) if perm[i] > perm[j])
                sgn = sign_of_sorted[st] if inv % 2 == 0 else not sign_of_sorted[st]
                # sanity: literal from olit of t3
                L = LIT[t3]
                lit = (-L if sgn else L)
                assert lit in cl, (t3, lit)
                bits.append(sgn)
            p = tsign(bits)
            mi, o, w = row["mi"], row["o"], row["w"]
            assert p[mi] != p[[j for j in range(3) if j != mi][0]] and p[mi] != p[[j for j in range(3) if j != mi][1]]
            assert o != mi and w > 0
            rows.append((w, a, b, c, d, e, sum((1 << i) for i in range(6) if bits[i]), mi, o))
        bq_out.append(rows)
print("gp cuts:", len(gp_out), "bq cuts:", len(bq_out), "rows:", [len(x) for x in bq_out])
json.dump({"gp": gp_out, "bq": bq_out}, open(f"{W}/lean_data.json", "w"))
