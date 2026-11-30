#!/usr/bin/env python3
"""Coordinate control for the octagon formulas (lazy second encoder): the 36-point set, read with the normalization of Theorem 2
(hull orbits A, B; five orbits in each cap family, numbered as seen from A_0 and B_0), satisfies every base clause of the
5+5 specification, and the checker finds no violated transitivity or polygon clause; with K=7 it does find violated ones.
usage: realcheck8.py LAZY2BIN WORKDIR constructions.json"""
import sys,json,os,subprocess,itertools,functools
HERE=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,HERE)
import make_specs as s
BIN,W,CJ=sys.argv[1:4]; os.makedirs(W,exist_ok=True)
G=[tuple(g) for d in json.load(open(CJ)) if d['id']=='width12-36' for g in d['generators']]
def det(p,q,r): return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])
R=lambda p:(-p[1],p[0]-p[1])
orb=[[g,R(g),R(R(g))] for g in G]
P=[p for o in orb for p in o]
# hull orbits
def extreme(p): return any(all(det(p,q,r)>0 for r in P if r not in (p,q)) for q in P if q!=p)
H=[o for o in orb if extreme(o[0])]; assert len(H)==2
A=H[0]; B=next(H[1][k:]+H[1][:k] for k in range(3) if all(det(A[0],H[1][k],r)>0 for r in P if r not in (A[0],H[1][k])))
fam=[[],[]]
for o in orb:
    if o in H: continue
    for k in range(3):
        x=o[k:]+o[:k]; p=x[0]
        if det(A[0],A[1],p)<0 and det(B[2],B[0],p)<0: fam[0].append(x); break
        if det(B[0],B[1],p)<0 and det(A[0],A[1],p)<0: fam[1].append(x); break
    else: raise SystemExit('orbit in no cap')
fam[0].sort(key=functools.cmp_to_key(lambda a,b:-1 if det(A[0],a[0],b[0])>0 else 1))
fam[1].sort(key=functools.cmp_to_key(lambda a,b:-1 if det(B[0],a[0],b[0])>0 else 1))
print('cap split',len(fam[0]),len(fam[1])); L=[p for o in [A,B]+fam[0]+fam[1] for p in o]
ok=True
for K in (8,7):
    sp=os.path.join(W,f'real{K}.spec'); open(sp,'w').write(s.two_cap(len(fam[0]),len(fam[1]),K,True).text())
    val={}
    for l in subprocess.run([BIN,'map',sp],capture_output=True,text=True).stdout.split('\n'):
        t=l.split()
        if not t: continue
        v=[int(x) for x in t[1:]]
        if t[0]=='T': x=(1 if det(L[v[0]],L[v[1]],L[v[2]])>0 else -1)*(1 if v[3]>0 else -1); assert val.setdefault(abs(v[3]),x)==x
        else:
            a,b,c,d=(L[i] for i in v[:4]); sg=[det(b,c,d),-det(a,c,d),det(a,b,d),-det(a,b,c)]; x=1 if sum(z>0 for z in sg)==2 else -1; assert val.setdefault(v[4],x)==x
    base=[l for l in subprocess.run([BIN,'base',sp],capture_output=True,text=True).stdout.split('\n') if l]
    bad=sum(not any(val[abs(int(x))]*(1 if int(x)>0 else -1)>0 for x in l.split()[:-1]) for l in base)
    m=os.path.join(W,f'real{K}.model'); open(m,'w').write('s SATISFIABLE\n'+'\n'.join('v '+' '.join(str(k*val[k]) for k in sorted(val)[i:i+100]) for i in range(0,len(val),100))+'\nv 0\n')
    r=subprocess.run([BIN,'check',sp,m,'1000'],capture_output=True,text=True); n=len([l for l in r.stdout.split('\n') if l])
    good=(bad==0 and (n==0)==(K==8)); ok&=good
    print(f'K={K}: base clauses {len(base)} violated {bad}; transitivity or polygon clauses violated: {n}',r.stderr.strip(),'as expected' if good else 'UNEXPECTED')
print('RESULT','the 36-point set satisfies the octagon formula and not the heptagon formula' if ok else 'FAILED')
