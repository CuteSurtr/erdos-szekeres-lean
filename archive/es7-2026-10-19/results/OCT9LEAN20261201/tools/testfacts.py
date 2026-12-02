#!/usr/bin/env python3
"""testfacts.py FACTS LO HI R N: evaluate the facts printed by Oct9/Test.lean on random real configurations of the cube (a test, not a proof)."""
import sys, numpy as np
fn, lo, hi, r, N = sys.argv[1], *map(int, sys.argv[2:6]); rng = np.random.default_rng(5)
F = [list(map(int, l.split())) for l in open(fn)]
def orb(c):
    x = c - 273; return (x // 16384, x // 128 % 128, x % 128)
U = np.array([[*orb(abs(f[0])), 1 if f[0] > 0 else -1] for f in F if len(f) == 1 and abs(f[0]) >= 273]); C = [f for f in F if len(f) > 1]
last = np.array([[*orb(abs(f[-1])), 1 if f[-1] > 0 else -1] for f in C]) if C else np.zeros((0, 4), int)
mp = max((len(f) - 1 for f in C), default=0); P = np.zeros((len(C), mp, 3), int)   # premises: literal -Y or Y (clause literals), i, j, sign
for k, f in enumerate(C):
    for j, l in enumerate(f[:-1]): x = abs(l) - 1; P[k, j] = (x // 16, x % 16, 1 if l > 0 else -1)
bad = 0; act = 0; used = np.zeros(len(C), bool)
for it in range(N):
    psi = np.zeros(16); psi[1:] = rng.uniform(1e-4, 1 - 1e-4, 15); w = hi - lo + 1
    psi[lo:lo + r] = np.sort(rng.uniform(1e-4, .5, r)); psi[lo + r:hi + 1] = np.sort(rng.uniform(.5, 1 - 1e-4, w - r))
    if it % 3 == 1: psi[lo:lo + r] = np.sort(rng.choice([1e-6, .25, .4999999], r) + rng.uniform(0, 1e-7, r)); psi[lo + r:hi + 1] = np.sort(rng.choice([.5, .75, .999999], w - r) + rng.uniform(0, 1e-7, w - r))
    rad = np.exp(-np.cumsum(rng.exponential(10. ** rng.uniform(-4, 1), 16)))
    ang = (psi[:, None] + np.arange(8)[None]) * np.pi / 4; X = (rad[:, None] * np.cos(ang)).ravel(); Y = (rad[:, None] * np.sin(ang)).ravel()
    def sgn(T):
        a, b, d = T[:, 0], T[:, 1], T[:, 2]; th = ang.ravel(); R = np.repeat(rad, 8)
        v = (np.sin(th[b] - th[a]) / R[d] + np.sin(th[d] - th[b]) / R[a] + np.sin(th[a] - th[d]) / R[b]); s = np.abs(v) / (1 / R[a] + 1 / R[b] + 1 / R[d]); return v, s
    v, s = sgn(U); wrong = (v * U[:, 3] < 0) & (s > 1e-9); bad += wrong.sum()
    if wrong.any() and bad < 20: print('unit', U[wrong][:2], v[wrong][:2])
    if len(C):
        v, s = sgn(last); ok = (v * last[:, 3] > 0) | (s <= 1e-9); prem = np.ones(len(C), bool)
        for j in range(mp):
            i1, j1, sg = P[:, j, 0], P[:, j, 1], P[:, j, 2]; lt = psi[i1] < psi[j1]; prem &= (sg == 0) | np.where(sg > 0, ~lt, lt)   # the clause literal is false
        w2 = prem & ~ok; bad += w2.sum(); act += prem.sum(); used |= prem
        if w2.any() and bad < 20: print('cond', [C[k] for k in np.nonzero(w2)[0][:2]])
print('units', len(U), 'conditional', len(C), 'configurations', N, 'violations', bad, 'conditional clauses with true premises', act, 'of them distinct', used.sum())
