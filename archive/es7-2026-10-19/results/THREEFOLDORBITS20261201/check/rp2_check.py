#!/usr/bin/env python3
"""Independent reconstruction of the twelve projective-plane formulas (six vertices).
Six generators u_0..u_5; labels 0..11 in x-order, label i is u_i and label 11-i is -u_i (i<6).
Orientation variables: one per unordered pair of opposite triples, chi(11-c,11-b,11-a) = -chi(a,b,c) on sorted triples.
Signotope clauses: on every four labels the signs of the four triples (lexicographic) change at most once.
Doubled signed area of (s_i u_i, s_j u_j, s_k u_k) = s_i s_j d_ij - s_i s_k d_ik + s_j s_k d_jk, d_ab = det(u_a,u_b).
Edge variables e_ab in {+1,-1}; every edge of the complex lies in two faces and enters them with opposite signs,
so the ten required forms sum to zero.  For each face and each value of its three edge coefficients (c_ij,c_ik,c_jk)
there are vertex signs and an overall sign t with t*(s_i s_j, -s_i s_k, s_j s_k) = (c_ij,c_ik,c_jk); the clause says
that the triple (s_i u_i, s_j u_j, s_k u_k) then has orientation t.
usage: rp2_check.py FOLDER    compares, as sets of clauses, with FOLDER/case00.cnf .. case11.cnf and checks that the
twelve complexes are exactly the images of one six-vertex complex under all 720 permutations, each a closed surface
with Euler characteristic 1 (a triangulated projective plane)."""
import sys,itertools,os,hashlib
BASE=[(0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5),(1,2,5),(1,3,4),(1,4,5),(2,3,4),(2,3,5)]
def par(t): return -1 if sum(t[i]>t[j] for i in range(3) for j in range(i+1,3))%2 else 1
var={}; nv=0
for t in itertools.combinations(range(12),3):
    if t in var: continue
    nv+=1; var[t]=nv; o=tuple(sorted(11-x for x in t)); assert o!=t; var[o]=-nv
def lit(a,b,c): return par((a,b,c))*var[tuple(sorted((a,b,c)))]
def formula(faces):
    cl=set()
    def add(c):
        c=frozenset(c)
        if not any(-x in c for x in c): cl.add(c)
    for q in itertools.combinations(range(12),4):
        s=[var[t] for t in itertools.combinations(q,3)]
        for i,j,k in itertools.combinations(range(4),3): add((-s[i],s[j],-s[k])); add((s[i],-s[j],s[k]))
    edges=sorted({e for f in faces for e in itertools.combinations(f,2)})
    ev={e:nv+1+i for i,e in enumerate(edges)}; seen=set()
    for f in faces:
        inc=[]
        for e in itertools.combinations(f,2):
            inc.append((ev[e],-1 if e in seen else 1)); seen.add(e)
        i,j,k=f
        table={}
        for s in itertools.product((1,-1),repeat=3):
            for t in (1,-1):
                co=(t*s[0]*s[1],-t*s[0]*s[2],t*s[1]*s[2])
                lab=[x if y>0 else 11-x for x,y in zip(f,s)]
                l=t*lit(*lab)
                assert table.setdefault(co,l)==l      # the two representations of one form name the same literal
        assert len(table)==8
        for co,l in table.items():
            # combinations(f,2) order: ij, ik, jk
            add([-(c*eps)*v for c,(v,eps) in zip(co,inc)]+[l])
    return cl,nv+len(edges),len(edges)
def surface(faces):
    from collections import Counter,defaultdict
    ed=Counter(e for f in faces for e in itertools.combinations(f,2)); assert set(ed.values())=={2} and len(set(faces))==10
    for v in range(6):
        adj=defaultdict(list)
        for f in faces:
            if v in f:
                a,b=[x for x in f if x!=v]; adj[a].append(b); adj[b].append(a)
        assert all(len(x)==2 for x in adj.values())
        st=[next(iter(adj))]; S=set(st)
        while st:
            for w in adj[st.pop()]:
                if w not in S: S.add(w); st.append(w)
        assert S==set(adj)
    assert 6-len(ed)+10==1
D=sorted({tuple(sorted(tuple(sorted(p[x] for x in f)) for f in BASE)) for p in itertools.permutations(range(6))})
print('labelled complexes',len(D)); assert len(D)==12
ok=True
for n,faces in enumerate(D):
    surface(faces)
    cl,nvars,ne=formula(faces)
    p=os.path.join(sys.argv[1],f'case{n:02d}.cnf'); have=set(); hdr=None; cnt=0
    for line in open(p):
        if line.startswith('p'): hdr=tuple(map(int,line.split()[2:4])); continue
        if line.startswith('c'): continue
        have.add(frozenset(int(x) for x in line.split()[:-1])); cnt+=1
    same=(have==cl and hdr==(nvars,cnt)); ok&=same
    print(f'case{n:02d}','identical clause set' if same else 'DIFFERENT',len(cl),cnt,hdr,hashlib.sha256(open(p,'rb').read()).hexdigest())
print('RESULT','all twelve formulas reconstructed' if ok else 'FAILED')
