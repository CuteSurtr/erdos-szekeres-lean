#!/usr/bin/env python3
"""Negative controls for the clause check: changed specifications and changed clauses must leave unjustified clauses.
usage: clause_check_controls.py WORKDIR COREDIR"""
import sys,os,subprocess,random
HERE=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,HERE)
import make_specs as s
W,C=sys.argv[1:3]; N=os.path.join(W,'bin','necessity'); T=os.path.join(W,'ctl'); os.makedirs(T,exist_ok=True)
def run(spec,cnf):
    r=subprocess.run([N,spec,cnf],capture_output=True,text=True); l=[x for x in r.stdout.split('\n') if x.startswith('clauses')]
    return 'RESULT every clause follows from the hypotheses and the axioms' in r.stdout.split('\n'), (l[0] if l else (r.stdout+r.stderr).strip()[:100])
def put(name,spec):
    p=os.path.join(T,name); open(p,'w').write(spec.text()); return p
ok=True
def expect(label,got,want):
    global ok
    good=(got[0]==want); ok&=good
    print(f"{label}\t{'accepted' if got[0] else 'rejected'}\t{'as expected' if good else 'UNEXPECTED'}\t{got[1]}",flush=True)
core=lambda i: os.path.join(C,i+'.cnf')
expect('W8-cap43 with its own hypotheses',run(os.path.join(HERE,'..','specs','W8-cap43.spec'),core('W8-cap43')),True)
expect('W8-cap43 read with cap sizes 5+2',run(put('a.spec',s.two_cap(5,2)),core('W8-cap43')),False)
expect('W8-cap5 read as 4+1',run(put('b.spec',s.two_cap(4,1)),core('W8-cap5')),False)
expect('W12-6-5 without the order units',run(put('c.spec',s.two_cap(6,5,8,False)),core('W12-6-5')),False)
expect('W12-6-5 read with K=9',run(put('d.spec',s.two_cap(6,5,9,True)),core('W12-6-5')),False)
pts=s.p31(); q=[pts[i] for i in range(31) if i not in (0,1,2,30)]; q[4]=(q[4][0]+9,q[4][1]-7)
expect('EXT27 with one old point moved',run(put('e.spec',s.extension(q,5)),core('EXT27-core2')),False)
P=list(__import__('itertools').combinations(range(10),2))
expect('NEST-chain10 without the containment of the innermost orbit',run(put('f.spec',s.nested(10,[x for x in P if x!=(8,9)],[])),core('NEST-chain10')),False)
expect('CC2-chain without the inner containment',run(put('g.spec',s.common((1,1),2,'antichain')),core('CC2-chain')),False)
# one literal flipped in one clause (three random clauses)
random.seed(1)
L=open(core('W8-cap43')).read().strip().split('\n')
for k in range(3):
    j=random.randrange(1,len(L)); t=L[j].split(); t[0]=str(-int(t[0])); M=list(L); M[j]=' '.join(t)
    p=os.path.join(T,'flip.cnf'); open(p,'w').write('\n'.join(M)+'\n')
    expect(f'W8-cap43 with the first literal of clause {j} negated',run(os.path.join(HERE,'..','specs','W8-cap43.spec'),p),False)
print('RESULT','all controls as expected' if ok else 'FAILED')
