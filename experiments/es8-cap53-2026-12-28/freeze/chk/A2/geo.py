"""geo.py: own decision procedure 'is this clause one of the geometry clauses F1..F8?' (README of N66N20261113, section 6.2). Imports no November program.
ok(c) returns the family name or None. The variable numbering is rebuilt from its description. Meaning of the clauses: PROOF.md section 3."""
import itertools,functools
ST=sorted((f for f in itertools.product(range(5),repeat=4) if f[0]>=f[1]>=f[2]>=f[3]),key=lambda f:(sum(f),f)); n=70
I=[{(a+1,y) for a in range(4) for y in range(1,f[a]+1)} for f in ST]; capH=[sum(x>0 for x in f) for f in ST]; cupH=[f[0] for f in ST]
DP=[[I[t]-I[s] for t in range(n)] for s in range(n)]                                  # labels possible for (s,t), s left of t
DR=[[{z for z in DP[s][t] if z[0]<=capH[s]+1 and z[1]<=cupH[s]+1} for t in range(n)] for s in range(n)]
can=[[bool(DR[s][t]) for t in range(n)] for s in range(n)]
odd=lambda q:sum(q[i]>q[j] for i in range(3) for j in range(i+1,3))%2
P2={q:i for i,q in enumerate(itertools.combinations(range(n),2))}; P3={q:i for i,q in enumerate(itertools.combinations(range(n),3))}
B3=7*len(P2); SEL=B3+len(P3)+916895+1; assert SEL==988541                             # 916895 = C(70,4) numbers are allotted to unused variables
bef=lambda x,y:(7*P2[x,y]+1) if x<y else -(7*P2[y,x]+1)
def ge(typ,x,y,k): return True if k<=1 else False if k>4 else 7*P2[min(x,y),max(x,y)]+(k if typ==0 else k+3)   # typ 0 = cap, 1 = cup; offsets 2..4 and 5..7
ori=lambda a,b,c:(-1 if odd((a,b,c)) else 1)*(B3+1+P3[tuple(sorted((a,b,c)))])        # true = positive determinant = cup when a,b,c is the x-order
CH={}; top=SEL+69; LC={}
for a,b,c in itertools.permutations(range(n),3):
    if can[a][b] and can[b][c] and can[a][c]:
        CH[a,b,c]=top; top+=6                                                          # C3,U3,C4,U4,C5,U5 = +1..+6
        for i in range(6): LC[CH[a,b,c]+1+i]=(i//2+3,i%2,a,b,c)
chain=lambda typ,k,a,b,c:CH[a,b,c]+1+2*(k-3)+typ
END={}
for p,u,q in CH:
    if (p,q) not in END: END[p,q]=top; top+=2                                          # CE, UE
assert top==1647026
def forced(a,b,c):
    'six-order test: no x-order of the three owners allows a negative determinant of (a,b,c)'
    for p in itertools.permutations(range(3)):
        x,y,z=[(a,b,c)[i] for i in p]; k=odd(p)
        if DP[x][y] and DP[y][z] and DP[x][z] and max(t[k] for t in DP[y][z])>min(t[k] for t in DP[x][y]): return False
    return True
def cl(l): return None if True in [x for x in l if x is True] else frozenset(x for x in l if x is not False)
@functools.lru_cache(None)
def pair(i,j):
    F={}
    for u,v in((i,j),(j,i)):
        if not can[u][v]: F[cl([-bef(u,v)])]='empty'; continue
        for a in range(1,5):
            for b in range(1,5):
                if (a,b) not in DR[u][v]: F[cl([-bef(u,v),*(-x if x is not True else False for x in(ge(0,i,j,a),ge(1,i,j,b))),ge(0,i,j,a+1),ge(1,i,j,b+1)])]='domain'
        if (u,v) in END: F[frozenset((-END[u,v]-1,-END[u,v]-2))]='octagon'
    for t in(0,1):
        for k in(2,3): F[frozenset((-ge(t,i,j,k+1),ge(t,i,j,k)))]='threshold'
    return F
@functools.lru_cache(None)
def triple(t):
    F={}
    for q in(t,(t[0],t[2],t[1])):
        if forced(*q): F[frozenset((ori(*q),))]='forced'
    for a,b,c in itertools.permutations(t):
        if not(can[a][b] and can[b][c]): continue
        F[frozenset((-bef(a,b),-bef(b,c),bef(a,c)))]='transitive'
        if not can[a][c]: continue
        for typ in(0,1):
            g=[-bef(a,b),-bef(b,c),-ori(a,b,c) if typ else ori(a,b,c)]
            for k in range(1,5): x=ge(typ,a,b,k); F[cl(g+[False if x is True else -x,ge(typ,b,c,k+1)])]='growth'
            F[frozenset(g+[chain(typ,3,a,b,c)])]='start'; F[frozenset((-chain(typ,5,a,b,c),END[a,c]+1+typ))]='end'
    return F
def quad(own,body):
    if len(body)==7:                                                                    # signotope: three premises x before y forming a path, four orientations
        nx={}; o=[]
        for x in body:
            v=abs(x)
            if v>B3+len(P3): return None
            if v>B3: o.append(x); continue
            if (v-1)%7: return None
            i,j=PL[(v-1)//7]; i,j=(j,i) if x>0 else (i,j)                                # literal says 'i before j' (x>0); its negation is the premise
            nx[i]=j
        st=set(nx)-set(nx.values())
        if len(nx)!=3 or len(st)!=1 or len(o)!=4: return None
        p=[st.pop()]
        while p[-1] in nx and len(p)<5: p.append(nx[p[-1]])
        if set(p)!=own or len(p)!=4: return None
        bits=[]
        for t in itertools.combinations(p,3):
            v=ori(*t); bits.append(1 if -v in o else 0 if v in o else 9)
        if 9 in bits or sum(x!=y for x,y in zip(bits,bits[1:]))<2: return None
        a,b,c,d=p; return 'signotope' if all((can[a][b],can[b][c],can[c][d],can[a][c],can[b][d],can[a][d])) else None
    if len(body)==4:                                                                    # chain step
        for x in body:
            if x<0 and -x in LC:
                k,typ,a,b,c=LC[-x]; d=own-{a,b,c}
                if k==5 or len(d)!=1: return None
                d,=d
                if not all((can[c][d],can[b][d],can[a][d])): return None                 # ab, bc, ac hold because the variable exists
                return 'step' if body=={x,-bef(c,d),-ori(b,c,d) if typ else ori(b,c,d),chain(typ,k+1,a,c,d)} else None
    return None
PL=list(P2)
def ok(c):
    own={-x-SEL for x in c if -SEL-69<=x<=-SEL}; body=frozenset(x for x in c if not -SEL-69<=x<=-SEL); m=len(own)
    if len(own)+len(body)!=len(c) or not body: return None
    return pair(*sorted(own)).get(body) if m==2 else triple(tuple(sorted(own))).get(body) if m==3 else quad(own,body) if m==4 else None
