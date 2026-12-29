# canonical assignment of owners in real/abstract maps satisfies every clause of the own row encoder; end-to-end control of the tail with L=20
import json,random,struct,itertools as it,enc
from st import *
from pysat.solvers import Solver
b=open('maps.bin','rb').read(); p=0; MP=[]; IXC={c:i for i,c in enumerate(CE)}
while p<len(b):
    n=struct.unpack_from('<i',b,p)[0]; p+=4; MP.append((n,b[p:p+n**3])); p+=n**3
def states(n,c):
    a=[[2]*n for _ in range(n)]; q=[[2]*n for _ in range(n)]; st=[]
    for v in range(n):
        I=set()
        for u in range(v):
            for t in range(u):
                if c[(t*n+u)*n+v]: q[u][v]=max(q[u][v],q[t][u]+1)
                else: a[u][v]=max(a[u][v],a[t][u]+1)
            I|={(i,j) for i in range(1,a[u][v]) for j in range(1,q[u][v])}
        st.append(IXC[frozenset(I)])
    return st,a,q
real=enc.enc
import types
src=open('enc.py').read().replace('return len(V),cl','return V,cl'); E=types.ModuleType('e'); exec(src,E.__dict__)
rnd=random.Random(9); tot=0; tests=0; cov=set()
for idx in list(range(32))+rnd.sample(range(32,512),88):
    n,c=MP[idx]; st,a,q=states(n,c); k=min(n,13); pts=rnd.sample(range(n),k)   # owners in random order, x order = pts value
    T=[st[x] for x in pts]; V,cl=E.enc(T); cov|=set(T); cup=lambda i,j,l:c[(i*n+j)*n+l]
    # chains through the chosen points only
    P=sorted(pts); ch=[{},{}]
    for t in (0,1):
        cur={(x,y,z) for x,y,z in it.combinations(P,3) if cup(x,y,z)==t}; ch[t][3]=cur
        for s in (4,5): cur={(x,z,w) for x,y,z in cur for w in P if w>z and cup(y,z,w)==t}; ch[t][s]=cur
    val={}
    for key,v in V.items():
        if key[0]=='b': val[v]=pts[key[1]]<pts[key[2]]
        elif key[0]=='g': x,y=sorted((pts[key[2]],pts[key[3]])); val[v]=(q if key[1] else a)[x][y]-1>=key[4]
        elif key[0]=='o':
            s=[pts[i] for i in key[1:]]; odd=((s[0]>s[1])+(s[0]>s[2])+(s[1]>s[2]))%2; val[v]=bool(cup(*sorted(s)))!=bool(odd)
        elif key[0]=='c': val[v]=(pts[key[3]],pts[key[4]],pts[key[5]]) in ch[key[1]][key[2]]
        else: val[v]=any(x==pts[key[2]] and z==pts[key[3]] for x,y,z in ch[key[1]][5])
    for d in cl: assert any(val[abs(x)]==(x>0) for x in d),(idx,d)
    tot+=len(cl); tests+=1
print('own row encoder: tests',tests,'clauses true',tot,'states covered',len(cov))
T=[list(map(int,l.split()))[:-1] for l in open(F0+'/tail_L20.txt')] if (F0:='/home/jay/research/data/es8-cap53-20261228/freeze') else 0
with Solver(name='cadical153',bootstrap_with=T) as S:
    for g in range(8):
        r=[]
        for i in range(4):
            u=set(states(*MP[4*g+i])[0]); r.append(S.solve(assumptions=[(S0+s if s in u else -S0-s) for s in range(70)]))
        print('map',g,'points',MP[4*g][0],'tail L=20 satisfied by images (id, cup<->cap, left-right, both):',r)
T=[list(map(int,l.split()))[:-1] for l in open(F0+'/tail_L16.txt')][15648:15648+1214]
with Solver(name='cadical153',bootstrap_with=T) as S:
    c={}
    for _ in range(4000):
        k=rnd.choice([0,5,14,15,16,16,16,17,17,17,18,30,68]); h=set(rnd.sample(range(2,70),k)); r=S.solve(assumptions=[(-S0-s if s in h else S0+s) for s in range(70)]); c.setdefault((k,r),0); c[k,r]+=1
print('counter on random selections (unused, allowed):',sorted(c.items()))
