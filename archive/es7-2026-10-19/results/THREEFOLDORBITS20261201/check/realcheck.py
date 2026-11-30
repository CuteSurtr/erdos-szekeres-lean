#!/usr/bin/env python3
"""Coordinate controls for the second encoder: an actual point set that satisfies the hypotheses of a specification must
satisfy every clause of its formula.  For every set the orbits are relabelled and rephased exactly as the
specification prescribes (order of the orbits, phase of each orbit), then every clause is evaluated.
usage: realcheck.py ENC2BIN SPECDIR WORKDIR constructions.json"""
import sys,json,itertools,subprocess,os,functools
ENC,SPEC,WD,CJ=sys.argv[1:5]; os.makedirs(WD,exist_ok=True)
D={d['id']:[tuple(g) for g in d['generators']] for d in json.load(open(CJ))}
def det(p,q,r): return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])
def R(p): return (-p[1],p[0]-p[1])
def orb(g): return [g,R(g),R(R(g))]
def phase_order(a,x):           # rephase orbit x so that x0 follows a0 in the hexagon of a and x
    for k in range(3):
        y=x[k:]+x[:k]
        if det(a[0],y[0],a[1])>0: # y0 lies beyond the edge a0a1
            return y
    raise ValueError
def phase_first(a,x):           # rephase orbit x (inside triangle a) so that x0 is first seen from a0
    for k in range(3):
        y=x[k:]+x[:k]
        if det(a[0],y[0],y[1])>0 and det(a[0],y[0],y[2])>0: return y
    raise ValueError
def evaluate(name,pts,centre=None):
    cnf=os.path.join(WD,name+'.cnf'); mp=os.path.join(WD,name+'.map')
    subprocess.run([ENC,os.path.join(SPEC,name+'.spec'),cnf,mp],check=True,stdout=subprocess.DEVNULL)
    val={}
    for l in open(mp):
        t=l.split(); v=[int(x) for x in t[1:]]
        if t[0]=='T':
            s=1 if det(pts[v[0]],pts[v[1]],pts[v[2]])>0 else -1
            x=s*(1 if v[3]>0 else -1)
            assert val.setdefault(abs(v[3]),x)==x,('orbit signs differ',v)
        else:
            a,b,c,d=(pts[i] for i in v[:4])
            sg=[det(b,c,d),-det(a,c,d),det(a,b,d),-det(a,b,c)]; x=1 if sum(z>0 for z in sg)==2 else -1
            assert val.setdefault(v[4],x)==x
    bad=n=0
    for l in open(cnf):
        if l[0] in 'pc': continue
        n+=1
        if not any(val[abs(int(x))]*(1 if int(x)>0 else -1)>0 for x in l.split()[:-1]): bad+=1
    os.unlink(cnf); os.unlink(mp)
    print(name,'clauses',n,'violated',bad,'OK' if bad==0 else 'FAILED',flush=True)
    return bad==0
def antichain(gens):
    A=orb(gens[0]); X=[phase_order(A,orb(g)) for g in gens[1:]]
    X.sort(key=functools.cmp_to_key(lambda p,q:-1 if det(A[0],p[0],q[0])>0 else 1))
    return [A]+X
ok=True
O=antichain(D['width8-24a']); ok&=evaluate('CTRL-direct8',[p for o in O for p in o])
O=antichain(D['width8-24b']); ok&=evaluate('CTRL-direct8',[p for o in O for p in o])
O=antichain(D['parent7-25'][:7])+[orb(D['parent7-25'][7])]; ok&=evaluate('CTRL-directparent7',[p for o in O for p in o])
g=D['nested9-27']; A=orb(g[0]); O=[A]+[phase_first(A,orb(x)) for x in g[1:]]; ok&=evaluate('CTRL-chain9-free',[p for o in O for p in o])
g=D['incomparable5-18']; B=orb(g[5]); O=[phase_order(B,orb(x)) for x in g[:5]]+[B]; ok&=evaluate('CTRL-inc5-free',[p for o in O for p in o])
# extension: the 31-point set itself satisfies the formula with 27 fixed and 4 further labels
g=D['extension-31']; P=[p for x in g for p in orb(x)]+[(0,0)]
Q=[P[i] for i in range(31) if i not in (0,1,2,30)]+[P[0],P[1],P[2],P[30]]
ok&=evaluate('CTRL-ext27to31',Q)
print('RESULT','every coordinate control satisfies its formula' if ok else 'FAILED')
