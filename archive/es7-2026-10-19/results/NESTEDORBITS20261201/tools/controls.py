#!/usr/bin/env python3
"""controls.py DIR: damaged copies of the Lean files in DIR must be rejected by Lean.
DIR is the output directory of check.sh (it holds the sources and the compiled files); LEAN and LEAN_PATH are read from the environment."""
import os, re, subprocess, sys, tempfile

D = os.path.abspath(sys.argv[1])
LEAN = os.environ['LEAN']

def compile_text(name, text):
    with tempfile.TemporaryDirectory(dir=D) as t:
        open(f'{t}/{name}.lean', 'w').write(text)
        env = dict(os.environ)
        r = subprocess.run([LEAN, '-j1', '-s', '65536', '-DElab.async=false', f'{name}.lean'], cwd=t, env=env,
                           capture_output=True, text=True)
        return r.returncode, r.stdout + r.stderr

CASES = [
    ('hexagon replaced by pentagon', 'NestedOrbitsBound',
     '    ¬ HasConvexNGon 6 (orbit3 o a ∪ orbit3 o b ∪ orbit3 o c) := by\n  rintro',
     '    ¬ HasConvexNGon 5 (orbit3 o a ∪ orbit3 o b ∪ orbit3 o c) := by\n  rintro'),
    ('bound h + 2 replaced by h + 1', 'NestedOrbitsBound',
     '(hsub : T ⊆ config o p) (hT : ConvexPosition T) : T.card ≤ h + 2 := by',
     '(hsub : T ⊆ config o p) (hT : ConvexPosition T) : T.card ≤ h + 1 := by'),
    ('rotation does not preserve the orientation', 'NestedOrbitsCore',
     '(hD : orient LA LB LC = orient UA UB UC) : False := by',
     '(hD : orient LA LB LC = -orient UA UB UC) : False := by'),
    ('second orbit not nested in the first', 'NestedOrbitsCore',
     'theorem no_three_pairs {o a b c : Point} (hab : StrictlyNested o a b)',
     'theorem no_three_pairs {o a b c : Point} (hab : StrictlyNested o b a)'),
    ('wrong angle of the rotation', 'NestedOrbitsCore',
     'noncomputable def rot (o p : Point) : Point := rotAbout o (2 * Real.pi / 3) p',
     'noncomputable def rot (o p : Point) : Point := rotAbout o (2 * Real.pi / 4) p'),
    ('sharpness with h + 3', 'NestedOrbitsSharp',
     'IsGreatest {n | HasConvexNGon n (config 0 p)} (h + 2) := by',
     'IsGreatest {n | HasConvexNGon n (config 0 p)} (h + 3) := by'),
    ('weak nesting with the wrong inclusion', 'NestedOrbitsWeak',
     '(hp : ∀ i j, i < j → tri o (p j) ⊆ tri o (p i)) {T : Finset Point}',
     '(hp : ∀ i j, i < j → tri o (p i) ⊆ tri o (p j)) {T : Finset Point}'),
    ('perturbed family equal to the given one', 'NestedOrbitsPerturb',
     'theorem exists_generic_near {h : ℕ} {o : Point} {p : Fin h → Point}\n    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) (h0 : ∀ i, p i ≠ o) {ε : ℝ}\n    (hε : 0 < ε) : ∃ q : Fin h → Point, (∀ i, dist (q i) (p i) < ε) ∧',
     'theorem exists_generic_near {h : ℕ} {o : Point} {p : Fin h → Point}\n    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) (h0 : ∀ i, p i ≠ o) {ε : ℝ}\n    (hε : 0 < ε) : ∃ q : Fin h → Point, (∀ i, dist (q i) (p i) = 0) ∧'),
]
ok = True
for what, mod, old, new in CASES:
    text = open(f'{D}/{mod}.lean').read()
    if text.count(old) != 1:
        print(f'{what}: the text to damage occurs {text.count(old)} times in {mod}'); ok = False; continue
    rc, out = compile_text(mod, text.replace(old, new))
    errs = [l for l in out.splitlines() if re.search(r': error', l)]
    print(f'{what} ({mod}): exit {rc}, {len(errs)} errors, ' + ('rejected' if rc != 0 and errs else 'NOT REJECTED'))
    ok = ok and rc != 0 and bool(errs)
# a statement without proof is reported by the axioms audit
text = ('import NestedOrbitsBound\nnamespace ErdosSzekeres.NestedOrbits\n'
        'theorem unproved {o a b c : Point} (hab : StrictlyNested o a b) (hbc : StrictlyNested o b c) :\n'
        '    ¬ HasConvexNGon 5 (orbit3 o a ∪ orbit3 o b ∪ orbit3 o c) := by\n  sorry\n'
        '#print axioms unproved\nend ErdosSzekeres.NestedOrbits\n')
rc, out = compile_text('Unproved', text)
seen = 'sorryAx' in out
print('statement without proof: the audit prints ' + ('sorryAx, reported' if seen else 'nothing, NOT REPORTED'))
ok = ok and seen
print('all controls behave as required' if ok else 'A CONTROL FAILED')
sys.exit(0 if ok else 1)
