#!/usr/bin/env python3
"""Independently audit the exact BFP certificate and generate its Lean proof."""
from pathlib import Path
from collections import Counter
import json,hashlib,subprocess,sys

HERE=Path(__file__).resolve().parent


def main():
    source=HERE/'small-area-patterns/central14_0.chirotope.json'
    signs={tuple(t[:3]):t[3] for t in json.loads(source.read_text())['chi']}
    certificate=HERE/'central14-biquadratic.json'
    cert=json.loads(certificate.read_text());assert cert['exact_certificate']
    def chi(t):
        parity=sum(t[i]>t[j] for i in range(3) for j in range(i+1,3))
        return signs[tuple(sorted(t))]*(-1 if parity%2 else 1)
    parsed=[];total=Counter();used=set()
    for record in cert['positive_dependence']:
        weight=record['weight'];assert type(weight)is int and weight>0
        a,b,c,d,e=record['GP_source']['anchor_and_four'];assert len({a,b,c,d,e})==5
        raw=[((a,b,c),(a,d,e)),((a,b,d),(a,c,e)),((a,b,e),(a,c,d))]
        pairs=[tuple(tuple(sorted(t)) for t in pair) for pair in raw]
        s=[chi(x)*chi(y)*(-1 if i==1 else 1) for i,(x,y) in enumerate(raw)]
        large=record['GP_source']['larger'];small=record['GP_source']['smaller']
        assert large!=small and all(s[i]==-s[large] for i in range(3) if i!=large)
        remaining=3-large-small
        row=Counter(pairs[large]);row.subtract(pairs[small]);row=Counter({t:v for t,v in row.items() if v})
        assert dict(row)=={tuple(t):v for t,v in record['row']}
        for t,v in row.items():total[t]+=weight*v
        used.update(t for pair in pairs for t in pair)
        parsed.append((weight,pairs[large],pairs[small],pairs[remaining]))
    assert all(v==0 for v in total.values())

    name=lambda t:'b'+'_'.join(map(str,t))
    pos=lambda t:'h'+name(t)
    pair=lambda ts:' * '.join(name(t) for t in ts)
    out=['','/- Ordinary nonrealizability: exact 50-term biquadratic certificate.',
         '   Every determinant identity is proved by ring; logarithms convert',
         '   strict product inequalities into a cancelling positive sum. -/',
         'theorem no_realization (p : Fin 14 → ℝ × ℝ) : ¬ Realizes p := by','  intro h']
    for t in sorted(used):
        i,j,k=t;expr=f'area (p {i}) (p {j}) (p {k})'
        if signs[t]<0:expr='-('+expr+')'
        out += [f'  let {name(t)} : ℝ := {expr}',f'  have {pos(t)} : 0 < {name(t)} := by']
        application=f'h {i} {j} {k} (by decide) (by decide)'
        out += [f'    exact {application}' if signs[t]>0 else f'    exact neg_pos.mpr ({application})']
    for i,(weight,large,small,remaining) in enumerate(parsed):
        allnames=sorted({name(t) for ts in (large,small,remaining) for t in ts})
        out += [f'  have g{i} : {pair(large)} = {pair(small)} + {pair(remaining)} := by',
                '    dsimp ['+', '.join(allnames)+', area]', '    ring',
                f'  have c{i} : {pair(small)} < {pair(large)} := by',
                f'    linarith only [g{i}, mul_pos {pos(remaining[0])} {pos(remaining[1])}]',
                f'  have l{i} : 0 < Real.log {name(large[0])} + Real.log {name(large[1])} -',
                f'      Real.log {name(small[0])} - Real.log {name(small[1])} := by',
                f'    have q := Real.log_lt_log (mul_pos {pos(small[0])} {pos(small[1])}) c{i}',
                '    rw [Real.log_mul (ne_of_gt '+pos(small[0])+') (ne_of_gt '+pos(small[1])+'),',
                '        Real.log_mul (ne_of_gt '+pos(large[0])+') (ne_of_gt '+pos(large[1])+')] at q',
                '    linarith only [q]']
    inequalities=[f'l{i}' for i,(w,*_) in enumerate(parsed) for _ in range(w)]
    expression=inequalities[0]
    for term in inequalities[1:]:expression=f'(add_pos {expression} {term})'
    out += [f'  have total := {expression}',
            '  have impossible : (0 : ℝ) < 0 := by',
            '    convert total using 1 <;> ring',
            '  exact (lt_irrefl (0 : ℝ)) impossible','',
            '#print axioms no_realization','']
    (HERE/'central14-biquadratic-fragment.lean').write_text('\n'.join(out))
    audit={'status':'PASS','inequalities':len(parsed),'total_positive_weight':len(inequalities),
           'brackets_used':len(used),'all_GP_sign_implications_checked':True,
           'weighted_coefficients_cancel':True,'certificate_sha256':hashlib.sha256(certificate.read_bytes()).hexdigest(),
           'scope':'Ordinary nonrealizability; no central symmetry assumption used.'}
    (HERE/'biquadratic-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
    subprocess.run([sys.executable,str(HERE/'generate_central14_lean.py')],check=True)
    print(json.dumps(audit),flush=True)


if __name__=='__main__':main()
