"""lemma_test.py: truth test of the new lemmas N4-N10 as they are stated in Lean (own code; definitions rewritten from Sem.lean and N66G15/Model.lean).
Objects: the stored sign maps of the class (47 to 50 points), random sub-maps, their reversals and colour exchanges; and real point sets for N5 (x -> -x)."""
import sys,glob,random,itertools
C=itertools.combinations; rnd=random.Random(7)
ST=sorted((f for f in itertools.product(range(5),repeat=4) if f[0]>=f[1]>=f[2]>=f[3]),key=lambda f:(sum(f),f)); IX={f:i for i,f in enumerate(ST)}
D={i for i,f in enumerate(ST) if f[0]==4 and f[3]>=1}; CC={i for i,f in enumerate(ST) if f[0]<=3 and f[3]==0}; FREE=set(range(2,70)); tau=[IX[tuple(sum(x>i for x in f) for i in range(4))] for f in ST]
assert len(D)==len(CC)==20 and {tau[s] for s in D}==D and {tau[s] for s in CC}==CC                       # N10
def paths5(n,col,k):                                           # pairs (p,q) with SEPath k p u q 5: explicit chains p<a<b<u<q with three colours k, by steps
    S={(p,p,v) for p in range(n) for v in range(p+1,n)}
    for _ in range(3): S={(p,u,v) for p,t,u in S for v in range(u+1,n) if col(t,u,v)==k}
    return {(p,v) for p,u,v in S},S
def state(n,col):
    r={}; st=[]
    for v in range(n):
        for u in range(v): r[u,v]=[2+max([r[t,u][k]-1 for t in range(u) if col(t,u,v)==k],default=0) for k in(0,1)]; assert max(r[u,v])<=5,'6-chain'
        st.append(IX[tuple(max([r[u,v][1]-1 for u in range(v) if i+1<=r[u,v][0]-1],default=0) for i in range(4))])
    return st
def one(n,col):
    e=[paths5(n,col,k)[0] for k in(0,1)]; assert not(e[0]&e[1]); st=state(n,col); assert len(set(st))==n
    E={v for v in range(n) if all(any(q==v for _,q in x) for x in e)}; S={v for v in range(n) if all(any(p==v for p,_ in x) for x in e)}
    assert E=={v for v in range(n) if st[v] in D}                                                        # N7
    assert all(st[v] in CC for v in S)                                                                   # N8
    un=len(FREE-set(st)); assert un==70-n or n<2                                                         # N4
    return E,S,set(st)
cnt=[0,0,0]
def four(n,col):
    rev=lambda i,j,k:col(n-1-k,n-1-j,n-1-i); E,S,U=one(n,col); E2,S2,U2=one(n,rev)
    assert E2=={n-1-v for v in S} and S2=={n-1-v for v in E}                                             # N6
    ok=lambda U:len(U&D)<=len(U&CC); assert ok(U) or ok(U2); assert len(E)>len(S) or ok(U); assert len(E2)>len(S2) or ok(U2)
    Et,St,Ut=one(n,lambda i,j,k:1-col(i,j,k)); assert Ut=={tau[s] for s in U}; assert Et==E and St==S
    cnt[0]+=1; cnt[1]+=not ok(U); cnt[2]+=bool(E) and bool(S)
    return len(E),len(S)
for f in sys.argv[1:]:
    b=open(f,'rb').read(); n=int.from_bytes(b[:4],'little'); c0=lambda i,j,k:b[4+(i*n+j)*n+k]
    r=four(n,c0); print(f.split('/')[-1],n,r)
    for _ in range(4): k=sorted(rnd.sample(range(n),rnd.randrange(20,n))); four(len(k),lambda i,j,l:c0(k[i],k[j],k[l]))
print('maps',cnt[0],'with the inequality false before the choice',cnt[1],'with points of both kinds',cnt[2])
ori=lambda p,q,r:(q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])                                         # N5 on real points: orient, cup = orient > 0
for _ in range(300):
    n=12; P=sorted((rnd.randrange(10**6),rnd.randrange(10**6)) for _ in range(n)); Q=[(-x,y) for x,y in P[::-1]]; assert all(a[0]<b[0] for a,b in zip(Q,Q[1:]))
    assert all((ori(Q[i],Q[j],Q[k])>0)==(ori(P[n-1-k],P[n-1-j],P[n-1-i])>0) for i,j,k in C(range(n),3))
print('300 real sets: colours of (-x,y) with reversed order as stated')
