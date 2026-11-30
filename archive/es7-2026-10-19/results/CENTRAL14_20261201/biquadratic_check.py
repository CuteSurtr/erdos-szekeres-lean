#!/usr/bin/env python3
"""Test ordinary realizability via necessary log-bracket GP inequalities.

A feasible relaxation is not a realization. An infeasible relaxation is
reported as a certificate only when an exact positive dependence is saved.
Reference: Richter-Gebert, Two interesting oriented matroids, Section 4.
"""
from pathlib import Path
from itertools import combinations
from collections import Counter
from fractions import Fraction
import argparse,json,math,time
import z3


def main():
    p=argparse.ArgumentParser();p.add_argument('witness',type=Path);p.add_argument('output',type=Path)
    p.add_argument('--seconds',type=int,default=60);a=p.parse_args();start=time.time()
    raw=json.loads(a.witness.read_text());n=raw['n']
    signs={tuple(t[:3]):t[3] for t in raw['chi']};triples=list(signs);ids={t:i for i,t in enumerate(triples)}
    def chi(t):
        parity=sum(t[i]>t[j] for i in range(3) for j in range(i+1,3))
        return signs[tuple(sorted(t))]*(-1 if parity%2 else 1)
    inequalities={}
    for anchor in range(n):
        for b,c,d,e in combinations([i for i in range(n) if i!=anchor],4):
            pairs=[((anchor,b,c),(anchor,d,e)),((anchor,b,d),(anchor,c,e)),((anchor,b,e),(anchor,c,d))]
            s=[chi(left)*chi(right)*(-1 if i==1 else 1) for i,(left,right) in enumerate(pairs)]
            assert set(s)=={-1,1}
            target=next(i for i in range(3) if s.count(s[i])==1)
            for other in range(3):
                if other==target:continue
                row=Counter()
                for t in pairs[target]:row[ids[tuple(sorted(t))]]+=1
                for t in pairs[other]:row[ids[tuple(sorted(t))]]-=1
                key=tuple(sorted((i,v) for i,v in row.items() if v))
                inequalities.setdefault(key,{'anchor_and_four':[anchor,b,c,d,e],'larger':target,'smaller':other})
    rows=list(inequalities);variables=[z3.Real(f'L{i}') for i in range(len(triples))]
    solver=z3.Solver();solver.set(timeout=a.seconds*1000)
    labels=[]
    for i,row in enumerate(rows):
        label=z3.Bool(f'I{i}');labels.append(label)
        solver.add(z3.Implies(label,z3.Sum([value*variables[j] for j,value in row])>=1))
    status=solver.check(*labels)
    result={'n':n,'inequalities':len(rows),'status':str(status),'seconds':time.time()-start,
            'scope':'Necessary log-bracket relaxation for ordinary realizability.'}
    if status==z3.unsat:
        core=[int(str(v)[1:]) for v in solver.unsat_core()]
        weights=[z3.Real(f'W{i}') for i in range(len(core))]
        cert=z3.Solver();cert.set(timeout=a.seconds*1000)
        cert.add(*[w>=0 for w in weights],z3.Sum(weights)==1)
        dictionaries=[dict(rows[i]) for i in core]
        for j in range(len(triples)):
            terms=[w*row[j] for w,row in zip(weights,dictionaries) if j in row]
            if terms:cert.add(z3.Sum(terms)==0)
        if cert.check()==z3.sat:
            model=cert.model();values=[Fraction(str(model.eval(w))) for w in weights]
            scale=math.lcm(*(v.denominator for v in values))
            selected=[(i,int(v*scale)) for i,v in zip(core,values) if v]
            sums=Counter();terms=[]
            for i,weight in selected:
                assert weight>0
                for j,value in rows[i]:sums[j]+=weight*value
                terms.append({'weight':weight,'row':[[list(triples[j]),v] for j,v in rows[i]],
                              'GP_source':inequalities[rows[i]]})
            assert all(v==0 for v in sums.values())
            result['positive_dependence']=terms
            result['exact_certificate']=True
        else:result['exact_certificate']=False
    a.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='positive_dependence'}),flush=True)


if __name__=='__main__':main()
