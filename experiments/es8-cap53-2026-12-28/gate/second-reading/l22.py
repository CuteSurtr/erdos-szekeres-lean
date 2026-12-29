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
F0='/home/jay/research/data/es8-cap53-20261228/freeze'
for L,g in ((22,4),(23,5)):
    T=[list(map(int,l.split()))[:-1] for l in open(F0+f'/tail_L{L}.txt')]
    with Solver(name='cadical153',bootstrap_with=T) as S:
        print('tail L',L,'map',g,'points',MP[4*g][0],[S.solve(assumptions=[(S0+s if s in u else -S0-s) for s in range(70)]) for i in range(4) for u in [set(states(*MP[4*g+i])[0])]])
