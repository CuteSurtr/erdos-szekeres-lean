"""own encoder: 'some set of K has points with exactly the states T' -> CNF.  Points = owners 0..m-1 of the states of T.
Variables: b[i,j] (i<j) i left of j; g[c,i,j,k] label coordinate c (0 cap,1 cup) of the pair >= k; o[i,j,k] det of owners i,j,k > 0;
chains  c[t,k,i,j,l]: a k-chain of colour t starts at i and has last two points j,l;  e[t,i,j]: 5-chain of colour t from i to j."""
import itertools as it,sys
from st import *
def enc(T):
    m=len(T); V={}; cl=[]
    def v(*k): return V.setdefault(k,len(V)+1)
    def B(i,j): return v('b',i,j) if i<j else -v('b',j,i)
    def O(i,j,k):
        s=((i>j)+(i>k)+(j>k))%2; return (-1 if s else 1)*v('o',*sorted((i,j,k)))
    def G(c,i,j,k): return v('g',c,min(i,j),max(i,j),k)
    ok=[[i!=j and bool(DOM[T[i]][T[j]]) for j in range(m)] for i in range(m)]
    for i,j in it.permutations(range(m),2):
        D=DOM[T[i]][T[j]]
        if not D: cl.append([-B(i,j)]); continue
        if i<j:
            for c in (0,1):
                for k in (2,3): cl.append([-G(c,i,j,k+1),G(c,i,j,k)])
        for x in range(1,5):
            for y in range(1,5):
                if (x,y) not in D:
                    c=[-B(i,j)]
                    for q,z in ((0,x),(1,y)):
                        if z>1: c.append(-G(q,i,j,z))
                        if z<4: c.append(G(q,i,j,z+1))
                    cl.append(c)
    for i,j,k in it.permutations(range(m),3):
        if not(ok[i][j] and ok[j][k]): continue
        h=[-B(i,j),-B(j,k)]; cl.append(h+[B(i,k)])
        if not ok[i][k]: continue
        for t in (0,1):
            s=O(i,j,k) if t==0 else -O(i,j,k)      # literal that is false when i,j,k (in this order) has colour t
            for z in range(1,5): cl.append(h+[s]+([-G(t,i,j,z)] if z>1 else [])+([G(t,j,k,z+1)] if z<4 else []))
            cl.append(h+[s,v('c',t,3,i,j,k)]); cl.append([-v('c',t,5,i,j,k),v('e',t,i,k)])
    for i,j in it.permutations(range(m),2):
        if ('e',0,i,j) in V: cl.append([-v('e',0,i,j),-v('e',1,i,j)])
    bad=[p for p in it.product((0,1),repeat=4) if sum(x!=y for x,y in zip(p,p[1:]))>1]
    for q in it.permutations(range(m),4):
        a,b,c,d=q
        if not all(ok[x][y] for x,y in it.combinations(q,2)): continue
        h=[-B(a,b),-B(b,c),-B(c,d)]; s=(O(a,b,c),O(a,b,d),O(a,c,d),O(b,c,d))
        for p in bad: cl.append(h+[-x if y else x for x,y in zip(s,p)])
        for t in (0,1):
            for k in (3,4): cl.append([-v('c',t,k,a,b,c),-B(c,d),s[3] if t==0 else -s[3],v('c',t,k+1,a,c,d)])
    return len(V),cl
def write(T,fn):
    n,cl=enc(T)
    with open(fn,'w') as f: f.write(f'p cnf {n} {len(cl)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in cl))
    return n,len(cl)
