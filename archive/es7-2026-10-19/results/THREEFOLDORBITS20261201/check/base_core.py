#!/usr/bin/env python3
"""Which of the 25 formulas with one extra orbit use no variable of the extra orbit (labels 30,31,32)?"""
import itertools,sys,glob,os,re
n=33
rot=lambda v,k:3*(v//3)+(v%3+k)%3
nv=0; lab={}; seen=set()
for size in (3,4):
    for t in itertools.combinations(range(n),size):
        if t in seen: continue
        nv+=1
        for k in range(3): seen.add(tuple(sorted(rot(v,k) for v in t)))
        lab[nv]=set(v//3 for v in t)
base=[]
for p in sorted(glob.glob(os.path.join(sys.argv[1],'*_compact.cnf'))):
    used=set()
    for line in open(p):
        if line[0] in 'pc': continue
        for x in line.split()[:-1]: used|=lab[abs(int(x))]
    b=os.path.basename(p)[:-12]
    print(b,'orbits used',sorted(used),'-> base pattern already impossible on 30 points' if 10 not in used else '-> needs the extra orbit')
    if 10 not in used: base.append(b)
print('RESULT base patterns',len(base),'of 25')
