import json,random,struct
from st import *
R=[frozenset(r) for r in json.load(open('rows.json'))]
# occupied sets of all 512 test maps, own state computation, and checks: rows, exchange-lex, mirror inequality
b=open('maps.bin','rb').read(); p=0; U=[]; IXC={c:i for i,c in enumerate(CE)}
while p<len(b):
    n=struct.unpack_from('<i',b,p)[0]; p+=4; c=b[p:p+n**3]; p+=n**3; a=[[2]*n for _ in range(n)]; q=[[2]*n for _ in range(n)]; st=[]
    for v in range(n):
        I=set()
        for u in range(v):
            for t in range(u):
                if c[(t*n+u)*n+v]: q[u][v]=max(q[u][v],q[t][u]+1)
                else: a[u][v]=max(a[u][v],a[t][u]+1)
            I|={(i,j) for i in range(1,a[u][v]) for j in range(1,q[u][v])}
        st.append(IXC[frozenset(I)])
    assert len(set(st))==n; U.append(frozenset(st))
print('maps',len(U),'sizes',sorted(map(len,U))[-3:],'states seen',len(frozenset().union(*U)))
print('rows inside a used set (must be 0):',sum(r<=u for u in U for r in R))
D={i for i in range(70) if ST[i][0]==4 and ST[i][3]>=1}; C={i for i in range(70) if ST[i][0]<=3 and ST[i][3]==0}; assert len(D)==20 and len(C)==20
# maps.bin starts with groups of 4 images: 0 identity, 1 cups<->caps, 2 left-right, 3 both
pr=json.load(open('/home/jay/research/data/es8-cap53-20261228/freeze/tail_L16.txt.json'))['pairs']
def lex(u):
    for s,t in pr:
        if (s in u)!=(t in u): return s not in u
    return True
mir=lambda u:len(u&D)<=len(u&C)
for g in range(8):
    z=U[4*g:4*g+4]; assert frozenset(TAU[s] for s in z[0])==z[1] and frozenset(TAU[s] for s in z[2])==z[3]
    v=[(lex(u),mir(u)) for u in z]; ok=[a and b for a,b in v]; assert (v[0][0] or v[1][0]) and (v[0][1] or v[2][1]) and any(ok); print(len(z[0]),v,[len(u&D)-len(u&C) for u in z])
S=set(R); mn=[r for r in sorted(S,key=len) if 1]
# minimal rows
by=[]; 
for r in mn:
    if not any(q<r for q in by): by.append(r)
print('rows',len(S),'minimal',len(by)); 
orb={min(tuple(sorted(r)),tuple(sorted(TAU[s] for s in r))) for r in by}; print('minimal up to transposition',len(orb)); json.dump(sorted(map(list,orb)),open('minrows.json','w'))
rnd=random.Random(3)
with open('sat.lst','w') as f:
    for i in range(12):
        u=rnd.choice(U); k=min(len(u),16); print('sat%d'%i,*sorted(rnd.sample(sorted(u),k)),file=f)
new={frozenset(r) for r in json.load(open('/home/jay/research/data/es8-cap53-20261228/freeze/new76.json'))}
rest=sorted(tuple(sorted(r)) for r in S-new); rnd=random.Random(20261228)
with open('samp.lst','w') as f:
    for i,r in enumerate(rnd.sample(rest,300)): print('s%d'%i,*r,file=f)
print('minimal rows among the 76:',sum(r in new for r in by))
