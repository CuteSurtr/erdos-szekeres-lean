"""dec.py DIR...: decode DIR/model (true variables) into a colouring of triples in x-order and count violations of the definition (four-point rule, 6-cap, 6-cup, common-ends octagon). Writes DIR/map.sign if 0 violations."""
import sys,itertools
n=70; P2={q:i for i,q in enumerate(itertools.combinations(range(n),2))}; P3={q:i for i,q in enumerate(itertools.combinations(range(n),3))}
B3=7*len(P2); SEL=B3+len(P3)+916895+1
for d in sys.argv[1:]:
    T=set(map(int,open(d+'/model').read().split())); U=[s for s in range(n) if SEL+s in T]
    bef=lambda x,y:(7*P2[x,y]+1 in T) if x<y else (7*P2[y,x]+1 not in T)
    rk={s:sum(bef(t,s) for t in U if t!=s) for s in U}; O=sorted(U,key=lambda s:rk[s]); m=len(O); tr=sorted(rk.values())==list(range(m))
    odd=lambda q:sum(q[i]>q[j] for i in range(3) for j in range(i+1,3))%2
    pos=lambda a,b,c:((B3+1+P3[tuple(sorted((a,b,c)))]) in T)!=bool(odd((a,b,c)))      # cup
    C={(i,j,k):pos(O[i],O[j],O[k]) for i,j,k in itertools.combinations(range(m),3)}
    bad=[];
    for a,b,c,e in itertools.combinations(range(m),4):
        r=(C[a,b,c],C[a,b,e],C[a,c,e],C[b,c,e])
        if sum(x!=y for x,y in zip(r,r[1:]))>1: bad.append((a,b,c,e))
    L={}
    big={0:0,1:0}
    for t in (0,1):
        for j in range(m):
            for i in range(j):
                L[t,i,j]=2+max([0]+[L[t,h,i]-1 for h in range(i) if C[h,i,j]==bool(t)]); big[t]=max(big[t],L[t,i,j])
    # 5-chains with common ends: from start p, best chain p..(u,v)
    oct_=0
    for p in range(m):
        S={}
        for t in (0,1):
            f={}
            for v in range(p+1,m):
                f[p,v]=2
                for u in range(p+1,v):
                    b=0
                    for h in range(p,u):
                        if (h,u) in f and f[h,u] and C[h,u,v]==bool(t): b=max(b,f[h,u]+1)
                    f[u,v]=b
            for (u,v),k in f.items():
                if k>=5: S.setdefault(v,set()).add(t)
        oct_+=sum(len(x)==2 for x in S.values())
    print(d.split('/')[-1],'points',m,'order total',tr,'| four-point violations',len(bad),'of',m*(m-1)*(m-2)*(m-3)//24,'| longest cap',big[0],'cup',big[1],'| octagon pairs',oct_)
    if not bad and tr and max(big.values())<=5 and not oct_:
        open(d+'/map.sign','w').write(f"{m}\n"+''.join('+' if C[q] else '-' for q in itertools.combinations(range(m),3))+'\n'); print('*** VALID MAP WRITTEN',d+'/map.sign')
