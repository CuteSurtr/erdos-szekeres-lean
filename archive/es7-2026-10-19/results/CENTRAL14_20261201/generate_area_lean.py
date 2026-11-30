#!/usr/bin/env python3
"""Render exact determinant identities into elementary Lean ring/linarith proofs."""
import json
from pathlib import Path
HERE=Path(__file__).resolve().parent

def main():
    rows=[]
    for folder in ('area-patterns','small-area-patterns'):
        rows += [r for r in json.loads((HERE/folder/'manifest.json').read_text()) if r['pairs']<=8]
    out=['import Mathlib.Data.Real.Basic','import Mathlib.Tactic.Ring','import Mathlib.Tactic.Linarith','',
         '/- Exact central-area obstructions, 31 October 2026.',
         '   These lemmas exclude the listed orientation patterns.',
         '   They do not assert ES(7)=33 or any 34-point upper bound. -/','',
         'namespace CentralAreaObstructions','',
         'def area (a b c : ℝ × ℝ) : ℝ :=',
         '  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)','']
    for r in rows:
        m=r['pairs'];name=r['id'];args=' '.join('u'+str(i) for i in range(m))
        def pt(i):return 'u'+str(i) if i<m else '(-u'+str(2*m-1-i)+')'
        areas=['area '+' '.join(pt(i) for i in t['triple']) for t in r['terms']]
        terms=[('' if t['sign']>0 else '-')+f"({t['weight']} * ({ar}))" for t,ar in zip(r['terms'],areas)]
        out += [f'theorem {name}_identity ({args} : ℝ × ℝ) :',
                '    '+' +\n    '.join(terms)+' = 0 := by','  dsimp [area]','  ring','',
                f'theorem {name}_impossible ({args} : ℝ × ℝ)']
        for i,(t,ar) in enumerate(zip(r['terms'],areas)):
            out += [f'    (h{i} : '+('0 < '+ar if t['sign']>0 else ar+' < 0')+')']
        out += ['    : False := by',f'  have hsum := {name}_identity {args}','  linarith [hsum]','',
                '#print axioms '+name+'_impossible','']
    out += ['end CentralAreaObstructions','']
    (HERE/'CentralAreaObstructions.lean').write_text('\n'.join(out))

if __name__=='__main__':main()
