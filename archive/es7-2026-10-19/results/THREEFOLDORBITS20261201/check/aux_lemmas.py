#!/usr/bin/env python3
"""Small lemmas on uniform acyclic rank-three chirotopes with few elements, as CNF formulas (expected UNSAT).
Each formula: one variable per triple (per orbit of triples with a symmetry), all three-term Grassmann-Pluecker
sign conditions, acyclicity, and the negated lemma.   usage: aux_lemmas.py OUTDIR"""
import itertools,os,sys
out=sys.argv[1]; os.makedirs(out,exist_ok=True)
def par(t): return -1 if sum(t[i]>t[j] for i in range(len(t)) for j in range(i+1,len(t)))%2 else 1
class C:
    def __init__(s,n,sym=None):
        s.n=n; s.nv=0; s.t={}; s.cl=[]; s.note=[]
        rot=sym or (lambda v,k:v); G=3 if sym else 1
        for t in itertools.combinations(range(n),3):
            if t in s.t: continue
            s.nv+=1
            for k in range(G):
                u=tuple(rot(v,k) for v in t); key=tuple(sorted(u)); val=par(u)*s.nv
                assert key not in s.t or s.t[key]==val; s.t[key]=val
        seen=set()
        def add(c):
            c=tuple(sorted(set(c)))
            if any(-x in c for x in c) or c in seen: return
            seen.add(c); s.cl.append(c)
        for five in itertools.combinations(range(n),5):
            for a in five:
                b,c,d,e=[x for x in five if x!=a]
                L=[s.O(a,b,c),s.O(a,d,e),s.O(a,b,d),s.O(a,c,e),s.O(a,b,e),s.O(a,c,d)]
                ids=sorted({abs(x) for x in L})
                for sg in itertools.product((1,-1),repeat=len(ids)):
                    A=dict(zip(ids,sg)); v=[A[abs(x)]*(1 if x>0 else -1) for x in L]
                    if v[0]*v[1]==-v[2]*v[3]==v[4]*v[5]: add([-i*A[i] for i in ids])
        for q in itertools.combinations(range(n),4):
            L=s.circ(q)
            add(L); add([-x for x in L])
    def O(s,a,b,c): return par((a,b,c))*s.t[tuple(sorted((a,b,c)))]
    def circ(s,q): a,b,c,d=q; return [s.O(b,c,d),-s.O(a,c,d),s.O(a,b,d),-s.O(a,b,c)]
    def new(s): s.nv+=1; return s.nv
    def inside(s,x,tri):       # literals that all hold when x lies inside the positively oriented triangle
        a,b,c=tri; return [s.O(a,b,x),s.O(b,c,x),s.O(c,a,x)]
    def flag(s,q):             # f true iff the four-set q is in convex position (the circuit splits 2+2)
        f=s.new(); L=s.circ(q)
        for sg in itertools.product((1,-1),repeat=4):
            A=dict(zip(range(4),sg))
            blk=[-A[i]*L[i] for i in range(4)]
            p=sg.count(1)
            if p in (0,4): continue
            s.cl.append(tuple(blk+[f if p==2 else -f]))
        return f
    def write(s,name,text):
        # the statement is kept beside the formula, the formula has no comments
        with open(os.path.join(out,name+'.cnf'),'w') as f:
            f.write(f'p cnf {s.nv} {len(s.cl)}\n')
            for c in s.cl: f.write(' '.join(map(str,c))+' 0\n')
        with open(os.path.join(out,name+'.txt'),'w') as f: f.write(text.strip()+'\n')
        print(name,s.nv,len(s.cl))
# 1. cap lemma: hexagon 0,3,1,4,2,5 (A=0,1,2, B=3,4,5) as the hull of 7 elements, c=6 outside both triangles
def base():
    s=C(7); cyc=[0,3,1,4,2,5]
    for j,a in enumerate(cyc):
        b=cyc[(j+1)%6]
        for x in range(7):
            if x not in (a,b): s.cl.append((s.O(a,b,x),))
    s.cl.append(tuple(-l for l in s.inside(6,(0,1,2)))); s.cl.append(tuple(-l for l in s.inside(6,(3,4,5))))
    caps=[]
    A=[0,1,2]; B=[3,4,5]
    for i in range(3):
        caps.append((-s.O(A[i],A[(i+1)%3],6),-s.O(B[(i+2)%3],B[i],6)))
        caps.append((-s.O(B[i],B[(i+1)%3],6),-s.O(A[i],A[(i+1)%3],6)))
    return s,caps
s,caps=base()
for x,y in caps: s.cl.append((-x,-y))
s.write('AUX-cap-some','Seven elements, hull hexagon A0 B0 A1 B1 A2 B2, c outside both triangles A and B: c lies in at least one of the six caps (negated: in none).')
s,caps=base(); sel=[]
for x,y in caps:
    v=s.new(); sel.append(v); s.cl+=[(-v,x),(-v,y)]
pr=[]
for a,b in itertools.combinations(sel,2):
    p=s.new(); pr.append(p); s.cl+=[(-p,a),(-p,b)]
s.cl.append(tuple(pr))
s.write('AUX-cap-one','The same seven elements: c does not lie in two different caps (negated: it lies in two).')
# 2. two disjoint successor 3-cycles on six elements
s=C(6)
for cyc in ((0,1,2),(3,4,5)):
    for i in range(3):
        a,b=cyc[i],cyc[(i+1)%3]
        for x in range(6):
            if x not in (a,b): s.cl.append((s.O(a,b,x),))
s.write('AUX-two-triangles','Six elements: it is impossible that every directed edge of each of two disjoint triangles has all other elements on its left.')
# 3. designated-point lemma for K=7, 8
for K in (5,6,7,8):
    s=C(K); fl={q:s.flag(q) for q in itertools.combinations(range(K),4)}
    for q in fl:
        if 0 in q: s.cl.append((fl[q],))
    s.cl.append(tuple(-fl[q] for q in fl if 0 not in q))
    s.write(f'AUX-designated{K}',f'{K} elements: if every four-set containing the element 0 is in convex position, then every four-set is.')
# 4. two orbits of an order-three symmetry: containment or convex position
rot=lambda v,k:3*(v//3)+(v%3+k)%3
for sg in (1,):
    s=C(6,rot); A=(0,1,2); B=(3,4,5)
    # orientation of A positive, of B positive (sg=1) or negative (sg=-1)
    s.cl.append((s.O(0,1,2),)); s.cl.append((sg*s.O(3,4,5),))
    TB=B if sg==1 else (3,5,4)
    s.cl.append(tuple(-l for l in s.inside(3,A)))   # 3 not inside A, hence no element of B is
    s.cl.append(tuple(-l for l in s.inside(0,TB)))
    fl={q:s.flag(q) for q in itertools.combinations(range(6),4)}
    s.cl.append(tuple(-fl[q] for q in fl))
    s.write('AUX-dichotomy','Six elements in two positively oriented orbits of an order-three automorphism: if neither triangle contains the other then all six are in convex position.')
# 5. all orbits of an order-three symmetry have the same orientation
s=C(6,rot); s.cl.append((s.O(0,1,2),)); s.cl.append((-s.O(3,4,5),))
s.write('AUX-orientation','Six elements in two orbits of an order-three automorphism: the two orbits have the same orientation (negated: opposite orientations).')
