# numerical sanity check of the sharpness family: largest convex subset for k = 2..7 (floating point, not part of any proof)
import math, random, itertools
def orient(a,b,c): return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
def maxconvex(P):
    # largest convex polygon through the lowest point, DP over sorted angles
    best=0; n=len(P)
    for i in range(n):
        o=P[i]
        Q=[p for p in P if (p[1],p[0])>(o[1],o[0])]
        Q.sort(key=lambda p: math.atan2(p[1]-o[1],p[0]-o[0]))
        m=len(Q); D={}
        for b in range(m):
            for c in range(b+1,m):
                v=3
                for a in range(b):
                    if orient(Q[a],Q[b],Q[c])>0: v=max(v,D[(a,b)]+1)
                D[(b,c)]=v
                best=max(best,v)
    return best
random.seed(5)
for k in range(2,8):
    q=math.pi/(2*k); C=math.cos(q); c=math.cos(2*q)
    for t in range(3):
        lo,hi=c/C,C
        r=lo+(hi-lo)*random.uniform(.1,.9)
        F=r*math.sin(3*q)/(math.sin(q)+r*math.sin(2*q))
        lo,hi=r*c,min(F,C)
        s=lo+(hi-lo)*random.uniform(.1,.9)
        P=[]
        for i in range(4*k):
            rho={0:1,1:r,2:1,3:s}[i%4]
            P.append((rho*math.cos(i*q),rho*math.sin(i*q)))
        mn=min(abs(orient(*T)) for T in itertools.combinations(P,3))
        m=maxconvex(P)
        print(k,'r=%.4f s=%.4f'%(r,s),'min|det|=%.2e'%mn,'max convex',m,'floor(5k/2)',5*k//2,'OK' if m==5*k//2 else 'BAD')
