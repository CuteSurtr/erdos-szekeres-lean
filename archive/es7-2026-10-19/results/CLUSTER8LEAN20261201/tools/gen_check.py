#!/usr/bin/env python3
"""gen_check.py [--check]: write src/Cluster8/CheckF.lean, CheckS0..3.lean (kernel evaluations in chunks) and Chain.lean from the numbers nF, nS of DataH.lean."""
import os, re, sys
N = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'src', 'Cluster8')
t = open(os.path.join(N, 'DataH.lean')).read(); nF = int(re.search(r'def nF : Nat := (\d+)', t).group(1)); nS = int(re.search(r'def nS : Nat := (\d+)', t).group(1))
fc = [(a, min(256, nF - a)) for a in range(0, nF, 256)]; sc = [(a, min(128, nS - a)) for a in range(0, nS, 128)]; K = 4; per = -(-len(sc) // K); out = {}
out['CheckF.lean'] = 'import Cluster8.Rup\n\n/-!\n# The formula clauses (kernel evaluation)\n-/\n\nnamespace Cluster8\n\n' + ''.join(f'theorem forms_{k} : formsOk {a} {n} = true := by decide +kernel\n' for k, (a, n) in enumerate(fc)) + '\nend Cluster8\n'
for q in range(K):
    out[f'CheckS{q}.lean'] = 'import Cluster8.Rup\n\n/-!\n# The proof steps (kernel evaluation)\n-/\n\nnamespace Cluster8\n\n' + ''.join(f'theorem steps_{k} : stepsOk {a} {n} = true := by decide +kernel\n' for k, (a, n) in enumerate(sc) if k // per == q) + '\nend Cluster8\n'
def chain(name, sound, ch, tot, f, pre):
    o = f'theorem {name} : ∀ i < {tot}, {f} i = true := by\n  intro i hi\n'
    for k, (a, n) in enumerate(ch):
        b = f'have := {sound} {pre}_{k} (i - {a}) (by omega)\n'; c = f'rwa [show {a} + (i - {a}) = i by omega] at this\n'
        o += f'  rcases Nat.lt_or_ge i {a + n} with h | h\n  · {b}    {c}' if k + 1 < len(ch) else f'  {b}  {c}'
    return o
out['Chain.lean'] = ''.join(f'import Cluster8.Check{x}\n' for x in ['F'] + [f'S{q}' for q in range(K)]) + '\n/-!\n# All formula clauses and all steps\n-/\n\nnamespace Cluster8\n\n' + chain('all_forms', 'formsOk_sound', fc, nF, 'formOk', 'forms') + '\n' + \
    chain('all_steps', 'stepsOk_sound', sc, nS, 'stepOk', 'steps') + f'\ntheorem last_step : ∃ k < {nS}, lcAt k = 0 := ⟨{nS - 1}, by decide, by decide +kernel⟩\n\nend Cluster8\n'
if '--check' in sys.argv:
    bad = [f for f, x in out.items() if open(os.path.join(N, f)).read() != x]; print('DIFFERS ' + ' '.join(bad) if bad else 'Check*.lean, Chain.lean OK'); sys.exit(bool(bad))
for f, x in out.items(): open(os.path.join(N, f), 'w').write(x)
print(nF, nS, len(fc), len(sc))
