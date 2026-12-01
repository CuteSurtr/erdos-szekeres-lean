#!/usr/bin/env python3
"""Negative controls: each entry changes a definition or a statement; the changed development must be rejected by Lean.
usage: negative_controls.py LIGHT_OUTPUT_DIRECTORY SCRATCH_DIRECTORY [lean]
LIGHT_OUTPUT_DIRECTORY is the output of light/check_light.sh (its compiled files are reused for the modules before the change)."""
import os, shutil, subprocess, sys
light, scratch, lean = sys.argv[1], sys.argv[2], (sys.argv[3] if len(sys.argv) > 3 else 'lean')
ORDER = ['Signs', 'Chirotope', 'Extension', 'Center', 'General', 'Commuting', 'Reorient', 'Covector', 'IntegerForm', 'PlanarInt']
C = [
 ('no change', 'Extension', '', '', True),
 ('wrong sign of the new element', 'Extension', '  | some a, some b, none => M.χ a b (h a)\n', '  | some a, some b, none => M.χ a b a\n', False),
 ('opposite sign of the new element', 'Extension', '  | some a, some b, none => M.χ a b (h a)\n', '  | some a, some b, none => M.χ b a (h a)\n', False),
 ('one sign of axiom (B2) reversed', 'Chirotope', '0 ≤ χ y₃ x₂ x₃ * χ y₁ y₂ x₁ →', '0 ≤ χ y₃ x₂ x₃ * χ y₁ x₁ y₂ →', False),
 ('acyclicity made empty', 'Chirotope', '∀ C, M.IsCircuit C → ¬ ∀ e, 0 ≤ C e', '∀ C, M.IsCircuit C → ¬ ∀ e, 0 ≤ C e ∧ False', False),
 ('uniformity for equal elements too', 'Chirotope', '  ∀ a b c, a ≠ b → a ≠ c → b ≠ c → M.χ a b c ≠ 0', '  ∀ a b c : E, M.χ a b c ≠ 0', False),
 ('the involution need not preserve signs', 'Extension', '  pres : M.Preserves h\n', '  pres : True\n', False),
 ('the map need not be an involution', 'Extension', '  inv : ∀ e, h (h e) = e\n', '  inv : ∀ e, h (h e) = h (h e)\n', False),
 ('circuit signs (+, +, +)', 'Center', 'C (some p) = 1 ∧ C (some (h p)) = 1 ∧ C none = -1 ∧', 'C (some p) = 1 ∧ C (some (h p)) = 1 ∧ C none = 1 ∧', False),
 ('uniqueness without acyclicity of the extension', 'Center', '    (hN : N.Extends M) (hac : N.Acyclic) (hfix : N.Preserves (Option.map h)) : N = H.center := by', '    (hN : N.Extends M) (hac : True) (hfix : N.Preserves (Option.map h)) : N = H.center := by', False),
 ('only c, p, p dependent in the uniform case', 'Center', 'H.center.χ none (some p) (some q) = 0 ↔ q = p ∨ q = h p', 'H.center.χ none (some p) (some q) = 0 ↔ q = p', False),
 ('formula with q on the other side', 'General', '    N.χ (some p) (some q) none = M.χ p q (h p) := by\n  by_cases', '    N.χ (some p) (some q) none = M.χ q p (h p) := by\n  by_cases', False),
 ('the extension is uniform', 'General', "        N' = N) ∧ ¬ N.Uniform := by", "        N' = N) ∧ N.Uniform := by", False),
 ('localization at p instead of h p', 'General', 'N.IsCocircuit (fun e => e.elim (X (h p)) X)', 'N.IsCocircuit (fun e => e.elim (X p) X)', False),
 ('product moves elements', 'Commuting', ': k (h p) = p := by', ': k (h p) ≠ p := by', False),
 ('negative instead of nonnegative cocircuits', 'Covector', '    M.Acyclic ↔ ∀ e, ∃ X, M.IsCocircuit X ∧ (∀ f, 0 ≤ X f) ∧ X e = 1', '    M.Acyclic ↔ ∀ e, ∃ X, M.IsCocircuit X ∧ (∀ f, 0 ≤ X f) ∧ X e = 0', False),
 ('integer form with another sign', 'IntegerForm', '      ∀ p q, ψ (some p) (some q) none = χ p q (h p) := by', '      ∀ p q, ψ (some p) (some q) none = χ q p (h p) := by', False),
 ('the six points are uniform', 'PlanarInt', '    ¬ (planar cross cross_spans).Uniform ∧', '    (planar cross cross_spans).Uniform ∧', False),
]
bad = 0
for i, (what, mod, old, new, expect) in enumerate(C):
    d = os.path.join(scratch, f'control{i:02d}')
    os.makedirs(os.path.join(d, 'InvolutionCenter'), exist_ok=True)
    shutil.copy(os.path.join(light, 'SignTypeStandIn.olean'), d)
    k = ORDER.index(mod); ok = True; where = ''
    for j, m in enumerate(ORDER):
        src = open(os.path.join(light, 'InvolutionCenter', m + '.lean'), encoding='utf8').read()
        p = os.path.join(d, 'InvolutionCenter', m + '.lean')
        if j < k:
            shutil.copy(os.path.join(light, 'InvolutionCenter', m + '.olean'), os.path.join(d, 'InvolutionCenter'))
            continue
        if m == mod and old:
            if src.count(old) < 1: print('control', i, 'text not found'); bad = 1
            src = src.replace(old, new, 1)
        open(p, 'w', encoding='utf8').write(src)
        r = subprocess.run([lean, '-j1', '-s', '65536', '-DElab.async=false', '-o', f'InvolutionCenter/{m}.olean', f'InvolutionCenter/{m}.lean'], cwd=d,
                           env={**os.environ, 'LEAN_PATH': os.path.abspath(d)}, capture_output=True, text=True)
        if r.returncode != 0:
            ok = False; where = m + ': ' + (r.stdout + r.stderr).split('\n')[0]; break
    verdict = 'as expected' if ok == expect else 'UNEXPECTED'
    bad |= ok != expect
    print(f'{i:2d} {what} [{mod}]: {"accepted" if ok else "rejected"} ({verdict}) {where}', flush=True)
    shutil.rmtree(d)
print('negative controls:', 'FAILED' if bad else f'{len(C) - 1} changed developments rejected, the unchanged one accepted')
sys.exit(bad)
