#!/usr/bin/env python3
"""core.py CNF TRIMMED_LRAT OUT_CNF OUT_LRAT
Extract the clauses of CNF that are named in TRIMMED_LRAT (hints, RAT hints) and renumber the proof.
The output formula is a literal subset of the input formula: each clause line is copied verbatim
(literals in the same order), in the original order.  Prints the index list hash and the counts."""
import sys,hashlib
cnf,lr,ocnf,olr=sys.argv[1:5]
cl=[]; nv=0; cur=[]
for line in open(cnf):
    if line[:1] in 'cp':
        if line[0]=='p': nv=int(line.split()[2])
        continue
    for x in line.split():
        v=int(x)
        if v==0: cl.append(cur); cur=[]
        else: cur.append(v)
m=len(cl)
steps=[]; used=set(); added={}
for line in open(lr):
    t=line.split()
    if not t: continue
    if len(t)>1 and t[1]=='d':
        steps.append(('d',[int(x) for x in t[2:] if x!='0'])); continue
    i=int(t[0]); z=t.index('0',1); lits=[int(x) for x in t[1:z]]; h=[int(x) for x in t[z+1:] if x!='0']
    steps.append(('a',i,lits,h))
    for x in h:
        if abs(x)<=m: used.add(abs(x))
idx=sorted(used); mp={o:k+1 for k,o in enumerate(idx)}
with open(ocnf,'w') as f:
    f.write(f'p cnf {nv} {len(idx)}\n')
    for o in idx: f.write(' '.join(map(str,cl[o-1]))+' 0\n')
nxt=len(idx); last=nxt; na=0; nd=0; rat=0; empt=0
with open(olr,'w') as f:
    for s in steps:
        if s[0]=='d':
            ids=[mp[x] for x in s[1] if x in mp]
            if ids: f.write(f'{last} d '+' '.join(map(str,ids))+' 0\n'); nd+=1
        else:
            _,i,lits,h=s; nxt+=1; mp[i]=nxt; last=nxt; na+=1
            hh=[(mp[abs(x)] if x>0 else -mp[abs(x)]) for x in h]
            if any(x<0 for x in h): rat+=1
            if not lits: empt+=1
            f.write(f'{nxt} '+''.join(f'{l} ' for l in lits)+'0 '+''.join(f'{x} ' for x in hh)+'0\n')
print(f'formula {m} clauses, core {len(idx)} clauses, steps {na} (rat {rat}, empty {empt}), deletion lines {nd}')
