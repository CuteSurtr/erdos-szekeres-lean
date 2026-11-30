#!/usr/bin/env python3
"""damage.py VERDICTS.tsv COREDIR WORKDIR   negative controls for cake_lpr (environment variable CAKE_LPR): for one or more
certificates of every group four damaged inputs, none of which may be accepted.
 D1 the hints of the final (empty-clause) step removed        D2 the final step removed
 D3 one literal of a derived clause in the middle negated     D4 an input clause used by the proof replaced by a tautology"""
import sys,os,subprocess
tsv,cores,W=sys.argv[1:4]; os.makedirs(W,exist_ok=True); CAKE=os.environ['CAKE_LPR']
FLAGS=os.environ.get('CAKE_FLAGS','--CML_HEAP_SIZE=4000 --CML_STACK_SIZE=1000').split()
rows=[l.rstrip('\n').split('\t') for l in open(tsv)]; head=rows[0]; D=[dict(zip(head,r)) for r in rows[1:]]
pick={}
for d in D: pick.setdefault((d['group'],d['encoder']),[]).append(d['id'])
ids=[i for v in pick.values() for i in sorted(set([v[0],v[len(v)//2]]))]
def run(c,q):
    open(os.path.join(W,'f.cnf'),'w').write('\n'.join(c)+'\n'); open(os.path.join(W,'p.lrat'),'w').write('\n'.join(q)+'\n')
    r=subprocess.run([CAKE]+FLAGS+[os.path.join(W,'f.cnf'),os.path.join(W,'p.lrat')],capture_output=True,text=True,errors='replace')
    return 's VERIFIED UNSAT' in r.stdout.split('\n'), (r.stdout+' '+r.stderr).strip().replace('\n',' / ')
bad=0; n=0
for i in ids:
    C=[l for l in open(os.path.join(cores,i+'.cnf')).read().split('\n') if l.strip()]; P=[l for l in open(os.path.join(cores,i+'.lrat')).read().split('\n') if l.strip()]
    add=[k for k,l in enumerate(P) if len(l.split())>1 and l.split()[1]!='d']
    def parse(l):
        t=l.split(); z=t.index('0',1); return t[0],t[1:z],t[z+1:]
    e=[k for k in add if not parse(P[k])[1]][0]; m=int([x for x in C if x.startswith('p')][0].split()[3]); T={}
    Q=list(P); Q[e]=parse(P[e])[0]+' 0 0'; T['D1']=(C,Q); T['D2']=(C,P[:e])
    mid=[k for k in add if parse(P[k])[1] and k!=e and not any(h.startswith('-') for h in parse(P[k])[2])]
    if mid:
        k=mid[len(mid)//2]; a,l,h=parse(P[k]); l=[str(-int(l[0]))]+l[1:]; Q=list(P); Q[k]=' '.join([a]+l+['0']+h); T['D3']=(C,Q)
    used=next(abs(int(h)) for k in add for h in parse(P[k])[2] if h!='0' and 0<abs(int(h))<=m)
    Cn=list(C); c=0
    for k,l in enumerate(Cn):
        if l[0] in 'cp': continue
        c+=1
        if c==used: Cn[k]='1 -1 0'; break
    T['D4']=(Cn,P)
    acc,so=run(C,P); n+=1; ok=acc; print(i,'D0','ACCEPTED' if acc else 'REJECTED','as expected' if ok else 'UNEXPECTED',so[:90],sep='\t',flush=True); bad+=not ok
    for k,(c_,q_) in T.items():
        acc,so=run(c_,q_); n+=1; ok=not acc; bad+=not ok
        print(i,k,'ACCEPTED' if acc else 'REJECTED','as expected' if ok else 'UNEXPECTED',so[:110],sep='\t',flush=True)
print(f'RESULT {n} runs on {len(ids)} certificates, {bad} unexpected'); sys.exit(1 if bad else 0)
