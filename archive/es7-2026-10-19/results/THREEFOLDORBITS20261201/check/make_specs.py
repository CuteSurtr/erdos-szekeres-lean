#!/usr/bin/env python3
"""Hypotheses of each finite case, written out from the statements, one function per family.
usage: make_specs.py OUTDIR   (writes one .spec file per case; the 31-point set is read from ../points/constructions.json)
Labels 3i, 3i+1, 3i+2 form orbit i; the rotation adds 1 to the phase.  Orbits 0 = A and 1 = B.
Output lines: S a b c s  (the ordered triple has orientation s), O a b c s (the same, for the relabelling
units), Q a b c d (four labels in convex position), P j i1 i2 ... (orbit j lies in one of the orbits i1, i2, ...)."""
import itertools, json, os, sys
HERE=os.path.dirname(os.path.abspath(__file__))

class Spec:
    def __init__(self,m,K=7,center=False):
        self.m=m; self.K=K; self.n=3*m+(1 if center else 0); self.z=3*m; self.lines=[]
    def R(self,v,k=1): return v if v>=3*self.m else 3*(v//3)+(v%3+k)%3
    def S(self,a,b,c,s=1): self.lines.append(f'S {a} {b} {c} {s}')
    def O(self,a,b,c,s=1): self.lines.append(f'O {a} {b} {c} {s}')
    def Q(self,f): self.lines.append('Q '+' '.join(map(str,sorted(f))))
    def P(self,j,ps): self.lines.append(f'P {j} '+' '.join(map(str,ps)))
    def hull(self,labels,cyc=(0,3,1,4,2,5)):          # cyc is the positive hull cycle of the listed labels
        for i,a in enumerate(cyc):
            b=cyc[(i+1)%len(cyc)]
            for c in labels:
                if c not in (a,b): self.S(a,b,c,1)
    def cap(self,i,fam):                              # orbit i lies in the cap family fam of the hexagon A0B0A1B1A2B2
        A=lambda k:k%3
        B=lambda k:3+k%3
        for k in range(3):
            p=3*i+k
            if fam==0:   # cap at the edge A_k B_k: beyond A_kA_{k+1} and beyond B_{k-1}B_k
                self.S(A(k),A(k+1),p,-1); self.S(B(k+2),B(k),p,-1)
            else:        # cap at the edge B_k A_{k+1}: beyond B_kB_{k+1} and beyond A_kA_{k+1}
                self.S(B(k),B(k+1),p,-1); self.S(A(k),A(k+1),p,-1)
    def pair(self,i,j):                               # orbits i, j incomparable: their union is in convex position
        six=[3*i,3*i+1,3*i+2,3*j,3*j+1,3*j+2]
        for f in itertools.combinations(six,4): self.Q(f)
    def order(self,x,y):                              # the convex hexagon of the orbits of x and y has the cycle x,y,Rx,Ry,R2x,R2y
        cyc=[x,y,self.R(x),self.R(y),self.R(x,2),self.R(y,2)]
        for t in itertools.combinations(cyc,3): self.S(*t,1)
    def positive(self,i): self.S(3*i,3*i+1,3*i+2,1)
    def contains(self,i,j):                           # triangle i contains triangle j
        for k in range(3):
            for t in range(3): self.S(3*i+k,3*i+(k+1)%3,3*j+t,1)
    def text(self):
        return f'n {self.n}\nm {self.m}\nK {self.K}\nsym 3\n'+'\n'.join(self.lines)+'\n'

def two_cap(w0,w1,K=7,order=False):
    """A, B span the hull hexagon; w0 orbits in cap family 0, w1 in family 1; all pairs incomparable."""
    m=2+w0+w1; s=Spec(m,K)
    s.hull(range(3*m))
    for i in range(2,m): s.cap(i,0 if i<2+w0 else 1)
    for i,j in itertools.combinations(range(m),2): s.pair(i,j)
    if order:   # inner orbits of one family are numbered in their angular order at A0, respectively B0
        for i,j in itertools.combinations(range(2,2+w0),2): s.O(0,3*i,3*j,1)
        for i,j in itertools.combinations(range(2+w0,m),2): s.O(3,3*i,3*j,1)
    return s

def cap2(query):
    s=two_cap(2,0)
    s.S(6,9,7,1)            # C before D in the cyclic order of their hexagon
    s.S(*query,1)           # the positive turn to be excluded
    return s
def cap3():
    s=two_cap(3,0)
    for t in ((6,9,7),(9,12,10),(6,12,7),(6,9,12)): s.S(*t,1)
    return s
def cap43_chain(extra):
    s=two_cap(4,3)
    rep=[0,6,9,12,15,3,18,21,24]
    for x,y in itertools.combinations(rep,2): s.order(x,y)
    if extra:
        for ch in ([0,6,9,12,15,3],[3,18,21,24,1]):
            for t in itertools.combinations(ch,3): s.S(*t,-1)
    return s

def parent(w0,w1):
    """A, B and w0+w1 cap orbits form an antichain; one more orbit contains all of them."""
    m=3+w0+w1; s=Spec(m); p=m-1
    for i in range(m): s.positive(i)
    s.hull(range(3*p))
    for i in range(2,p): s.cap(i,0 if i<2+w0 else 1)
    for i,j in itertools.combinations(range(p),2): s.pair(i,j)
    for i in range(p): s.contains(p,i)
    return s

def outer(s,split,old_labels):
    """antichain part shared by the cap formulas: hull of the old labels, caps, positive orbits, pair hexagons
    with the angular order of the representatives in the sector A0 .. B0 .. A1"""
    o=2+sum(split); f0=list(range(2,2+split[0])); f1=list(range(2+split[0],o))
    s.hull(old_labels)
    for i in f0: s.cap(i,0)
    for i in f1: s.cap(i,1)
    for i in range(s.m): s.positive(i)
    for i,j in itertools.combinations(range(o),2): s.pair(i,j)
    rep=[0]+[3*i for i in f0]+[3]+[3*i for i in f1]
    for x,y in itertools.combinations(rep,2): s.order(x,y)
    return f0,f1

def common(split,inner,kind):
    """four (or more) incomparable orbits with the given cap split, and inner orbits inside all of them:
    kind 'chain' (nested) or 'antichain' (pairwise incomparable, numbered in angular order)"""
    o=2+sum(split); m=o+inner; s=Spec(m)
    outer(s,split,range(3*m))
    for i in range(o):
        for j in range(o,m): s.contains(i,j)
    for i,j in itertools.combinations(range(o,m),2):
        if kind=='chain': s.contains(i,j)
        else: s.pair(i,j); s.order(3*i,3*j)
    return s

def caps_with_children(parents,children,free=None,where=None):
    """external orbits: 'parents' = (p0,p1) maximal orbits, 'children' = (q0,q1) nonmaximal ones, each child
    below at least one parent of its own cap.  free: one more orbit; where = its placement."""
    p0,p1=parents; q0,q1=children; o=2+p0+p1; c=o+q0+q1; m=c+(1 if free else 0); s=Spec(m)
    old=3*c if (free and where not in ('only0','only1','both')) else 3*m
    f0,f1=outer(s,parents,range(old))
    fam=[0]*q0+[1]*q1
    for j,f in zip(range(o,c),fam):
        s.cap(j,f)
        for i in (0,1): s.pair(i,j)
        # opposite caps are incomparable and their representatives are ordered around the hexagon
        prs=([(0,3*j),(3*j,3)]+[(3*j,3*i) for i in f1]) if f==0 else ([(0,3*j),(3,3*j)]+[(3*i,3*j) for i in f0])
        for x,y in prs: s.order(x,y); s.pair(x//3,y//3)
    for i,j in itertools.combinations(range(o,c),2): s.pair(i,j); s.order(3*i,3*j)
    for j,f in zip(range(o,c),fam): s.P(j,f0 if f==0 else f1)
    x=m-1
    if where in ('only0','only1'):
        i=int(where[-1]); u=1-i
        s.contains(i,x); s.S(3*u,3*u+1,3*x,-1); s.pair(u,x)
    elif where=='both': s.contains(0,x); s.contains(1,x)
    elif where=='contains_both': s.contains(x,0); s.contains(x,1)
    elif where and where.startswith('hull'):
        k=int(where[4]); u=1-k
        s.hull(range(3*m),(3*x,3*k,3*x+1,3*k+1,3*x+2,3*k+2))
        if where.endswith('contains_other'): s.contains(x,u)
        else: s.pair(x,u)
    return s

def cap_matching():
    """four nested pairs in cap 0 (parents 2..5, children 7..10) and one orbit (6) in cap 1"""
    s=Spec(11); f0,f1=outer(s,(4,1),range(33))
    for j in range(7,11):
        s.cap(j,0)
        for i in (0,1): s.pair(i,j)
        for x,y in [(0,3*j),(3*j,3)]+[(3*j,3*i) for i in f1]: s.order(x,y); s.pair(x//3,y//3)
    for i in range(4): s.contains(2+i,7+i)
    return s

def chain3():
    s=Spec(5); s.hull(range(15))
    for i in (2,3,4): s.cap(i,0)
    for i,j in itertools.combinations(range(5),2):
        if i<2: s.pair(i,j)
    for i in range(5): s.positive(i)
    s.contains(2,3); s.contains(3,4)
    return s
def bowtie(w):
    s=two_cap(*w)
    for cyc in ([0,6,1,7,2,8],[6,3,7,4,8,5]):
        for i,a in enumerate(cyc):
            b=cyc[(i+1)%6]
            for y in (9,10,11): s.S(a,b,y,1)
    return s
def standard3():
    s=Spec(6)
    for i in range(6): s.positive(i)
    for i in range(3):
        for j in range(3):
            if i!=j: s.contains(3+i,j)
    for i in range(3): s.pair(i,3+i)
    for i,j in itertools.combinations(range(3),2): s.pair(i,j); s.pair(3+i,3+j)
    return s
def reverse_interval():
    """A, B, X incomparable, X in cap family 0; Y inside both A and B, Y and X incomparable"""
    s=Spec(4); s.hull(range(12)); s.cap(2,0)
    for i in range(4): s.positive(i)
    for i,j in ((0,1),(0,2),(1,2),(2,3)): s.pair(i,j)
    for i in (0,1): s.contains(i,3)
    return s

def nested(m,containments,incomparable):
    """auxiliary centre z inside every orbit triangle, representatives of the orbits 1.. in the sector from
    0 to R0 as seen from z, the listed containments and incomparable pairs"""
    s=Spec(m,7,True)
    for i in range(m): s.positive(i)
    for i,j in containments: s.contains(i,j)
    for i,j in incomparable: s.pair(i,j)
    for i in range(m):
        for k in range(3): s.S(3*i+k,3*i+(k+1)%3,s.z,1)
    for i in range(1,m): s.S(s.z,0,3*i,1); s.S(s.z,3*i,1,1)
    return s

def extension(points,new):
    """fixed points (exact integer coordinates) with their orientations, and 'new' further labels"""
    n=len(points)
    L=[f'n {n+new}','m 0','K 7','sym 1',f'old {n}']
    for a,b,c in itertools.combinations(range(n),3):
        (x1,y1),(x2,y2),(x3,y3)=points[a],points[b],points[c]
        d=(x2-x1)*(y3-y1)-(y2-y1)*(x3-x1)
        assert d!=0
        L.append(f'S {a} {b} {c} {1 if d>0 else -1}')
    class T:
        def text(self): return '\n'.join(L)+'\n'
    return T()

def p31():
    """the 31-point set: ten generators under R(u,v)=(-v,u-v) and the origin; labels 3i, 3i+1, 3i+2 = g, Rg, R^2g, label 30 = origin"""
    d=[x for x in json.load(open(os.path.join(HERE,'..','points','constructions.json'))) if x['id']=='extension-31'][0]
    pts=[]
    for (u,v) in d['generators']: pts+= [(u,v),(-v,u-v),(v-u,-u)]
    pts.append((0,0))
    return pts


# ---------------------------------------------------------------- formulas without reductions
# all orbits positively oriented (two orbits of a free order-three automorphism have the same orientation)
def antichain(m,K=7,parent_orbit=False,numbering=True):
    """m pairwise incomparable orbits (and one orbit containing all of them).  Relabelling that loses nothing:
    orbit i>0 is rephased so that its point 0 follows A_0 in the hexagon of A = orbit 0 and orbit i; the orbits 1..
    are numbered in the order in which their points 0 are seen from A_0 (they lie on one side of A_0A_1)."""
    sp=Spec(m+(1 if parent_orbit else 0),K)
    for i in range(sp.m): sp.positive(i)
    for i,j in itertools.combinations(range(m),2): sp.pair(i,j)
    for i in range(1,m): sp.order(0,3*i)
    if numbering:
        for i,j in itertools.combinations(range(1,m),2): sp.O(0,3*i,3*j,1)
    if parent_orbit:
        for i in range(m): sp.contains(m,i)
    return sp
def first(sp,a,i):
    """orbit i lies inside the triangle of orbit a: rephase it so that, seen from a_0, its point 0 comes first"""
    sp.O(3*a,3*i,3*i+1,1); sp.O(3*a,3*i,3*i+2,1)
def chain_free(m,phases=True):
    sp=Spec(m)
    for i in range(m): sp.positive(i)
    for i,j in itertools.combinations(range(m),2): sp.contains(i,j)
    if phases:
        for i in range(1,m): first(sp,0,i)
    return sp
def inc_free(h):
    """orbits 0..h-1 nested, orbit h incomparable with all of them (each rephased along the hexagon with orbit h)"""
    sp=Spec(h+1)
    for i in range(h+1): sp.positive(i)
    for i,j in itertools.combinations(range(h),2): sp.contains(i,j)
    for i in range(h): sp.pair(i,h); sp.order(3*h,3*i)
    return sp
def inc_nophase(h):
    """the same without any relabelling: orbits 0..h-1 nested, orbit h incomparable with all of them, all positive"""
    sp=Spec(h+1)
    for i in range(h+1): sp.positive(i)
    for i,j in itertools.combinations(range(h),2): sp.contains(i,j)
    for i in range(h): sp.pair(i,h)
    return sp
def desc_free(h,phases=True):
    """orbits 0, 1 incomparable, orbits 2..h+1 nested inside both (phases=False: without Lemma 4 for the nested orbits)"""
    sp=Spec(h+2)
    for i in range(h+2): sp.positive(i)
    sp.pair(0,1); sp.order(0,3)
    for j in range(2,h+2):
        sp.contains(0,j); sp.contains(1,j)
        if phases: first(sp,0,j)
    for i,j in itertools.combinations(range(2,h+2),2): sp.contains(i,j)
    return sp
# ---------------------------------------------------------------- small lemmas about caps and phases (negated)
def lm_base(fams):
    sp=Spec(2+len(fams)); sp.hull(range(3*sp.m))
    for i in range(sp.m): sp.positive(i)
    sp.pair(0,1)
    for k,f in enumerate(fams): sp.cap(2+k,f)
    for k in range(len(fams)):
        for i in (0,1): sp.pair(i,2+k)
    return sp
def lemmas():
    out={}
    for k in (1,2):
        sp=lm_base((0,1)); sp.pair(2,3); sp.order(6,9+k); out[f'LM-opposite-phase{k}']=sp
    sp=lm_base((0,1)); sp.pair(2,3); sp.order(6,9); out['CTRL-LM-opposite-phase0']=sp
    sp=lm_base((0,0)); sp.pair(2,3); sp.order(6,11); out['LM-same-phase2']=sp
    sp=lm_base((0,0)); sp.pair(2,3); sp.order(6,9); out['CTRL-LM-same-phase0']=sp
    sp=lm_base((0,0)); sp.pair(2,3); sp.order(9,6); out['CTRL-LM-same-phase1']=sp
    sp=lm_base((0,0,0))
    for i,j in ((2,3),(3,4),(2,4)): sp.pair(i,j)
    sp.order(6,9); sp.order(9,12); sp.order(12,6); out['LM-same-cycle']=sp
    for nm,x,y in (('LM-three-phase2',3,8),('CTRL-LM-three-phase0',3,6)):
        sp=Spec(3)
        for i in range(3): sp.positive(i)
        for i,j in itertools.combinations(range(3),2): sp.pair(i,j)
        sp.order(0,3); sp.order(0,6); sp.order(x,y); out[nm]=sp
    sp=Spec(4)
    for i in range(4): sp.positive(i)
    for i,j in itertools.combinations(range(4),2): sp.pair(i,j)
    for x in (3,6,9): sp.order(0,x)
    sp.order(3,6); sp.order(6,9); sp.order(9,3); out['LM-four-cycle']=sp
    return out
def chain2():
    sp=Spec(4); sp.hull(range(12))
    for i in (2,3): sp.cap(i,0)
    for i,j in itertools.combinations(range(4),2):
        if i<2: sp.pair(i,j)
    for i in range(4): sp.positive(i)
    sp.contains(2,3)
    return sp
CASES9=[(n0,n1,p0,p1) for n0,n1 in ((8,1),(7,2),(6,3),(5,4)) for p0,p1 in itertools.product(range(1,5),repeat=2) if 0<=n0-p0<=4 and 0<=n1-p1<=4 and 3<=p0+p1<=6]
CASES8=[(n0,n1,p0,p1) for n0,n1 in ((6,2),(5,3),(4,4)) for p0 in range(1,5) for p1 in range(1,5) if 0<=n0-p0<=4 and 0<=n1-p1<=4 and p0+p1<=6 and n0-p0+n1-p1<=6 and not (n0==n1 and p0<p1)]
def all_specs():
    P=lambda m:list(itertools.combinations(range(m),2))
    sp={}
    # ---- first-encoder cores of October 2026
    sp['W8-cap5']=two_cap(5,0); sp['W8-cap43']=two_cap(4,3)
    sp['W8-cap2left']=cap2((0,6,9)); sp['W8-cap2right']=cap2((6,9,3)); sp['W8-cap3outward']=cap3()
    sp['W8-cap43short']=cap43_chain(True)
    for a,b in ((11,0),(10,1),(9,2),(8,3),(7,4),(6,5)): sp[f'W12-{a}-{b}']=two_cap(a,b,8,True)
    sp['PW7-cap4']=parent(4,0); sp['PW7-33']=parent(3,3); sp['PW7-42']=parent(4,2)
    sp['CC2-chain']=common((1,1),2,'chain'); sp['CC2-antichain']=common((1,1),3,'antichain')
    sp['LL-chain3']=chain3(); sp['LL-bowtie']=bowtie((1,1)); sp['LL-bowtie-same']=bowtie((2,0))
    sp['LL-standard3']=standard3(); sp['LL-reverse-interval']=reverse_interval()
    sp['NEST-inc6abs']=nested(7,P(6),[(i,6) for i in range(6)])
    sp['NEST-common6']=nested(8,[(i,j) for i in (0,1) for j in range(2,8)]+list(itertools.combinations(range(2,8),2)),[(0,1)])
    sp['NEST-chain10']=nested(10,P(10),[])
    for n,(n0,n1,p0,p1) in enumerate(CASES8,1): sp[f'EXT8-case{n:02d}_n{n0}{n1}_p{p0}{p1}']=caps_with_children((p0,p1),(n0-p0,n1-p1),True,'free')
    sp['CAP71-case01_n71_p31']=caps_with_children((3,1),(4,0))
    # ---- listed only (implied by the public threefold row for actual point sets)
    for n,(n0,n1,p0,p1) in enumerate(CASES9,1): sp[f'CAP9-case{n:02d}_n{n0}{n1}_p{p0}{p1}']=caps_with_children((p0,p1),(n0-p0,n1-p1))
    for w in ('only0','only1','both'): sp['CAP8IN-cap8_plus_'+w]=caps_with_children((4,0),(4,0),True,w)
    for w in ('contains_both','hull0_contains_other','hull0_incomparable_other','hull1_contains_other','hull1_incomparable_other'):
        sp['CAP8OUT-cap8_outside_'+w]=caps_with_children((4,0),(4,0),True,w)
    sp['CAP71-free']=caps_with_children((4,1),(3,0),True,'free')
    sp['CAP81-opposite']=cap_matching()
    # ---- extension capacity
    pts=p31(); q=[pts[i] for i in range(31) if i not in (0,1,2,30)]
    sp['EXT27-core2']=extension(q,5); sp['EXT30-core']=extension(pts[:30],2); sp['EXT31-core']=extension(pts,1)
    # ---- the 28 count patterns for eight external orbits, thirty points (second encoder)
    for n0,n1,p0,p1 in CASES8+[(7,1,3,1),(7,1,4,1),(8,0,4,0)]: sp[f'P8-n{n0}{n1}_p{p0}{p1}']=caps_with_children((p0,p1),(n0-p0,n1-p1))
    # ---- formulas without reductions (second encoder)
    sp['W8-direct9']=antichain(9); sp['PW7-direct8']=antichain(8,7,True); sp['W12-direct13']=antichain(13,8)
    sp['NEST-chain10-free']=chain_free(10); sp['NEST-inc6-free']=inc_free(6); sp['NEST-common6-free']=desc_free(6)
    sp['W8-direct9-noorder']=antichain(9,7,False,False)
    sp['NEST-inc6-nophase']=inc_nophase(6); sp['NEST-common6-noorder']=desc_free(6,False); sp['NEST-chain10-noorder']=chain_free(10,False)
    sp.update(lemmas())
    # ---- satisfiable controls
    sp['CTRL-direct8']=antichain(8); sp['CTRL-directparent7']=antichain(7,7,True); sp['CTRL-direct12-k8']=antichain(12,8)
    sp['CTRL-chain9-free']=chain_free(9); sp['CTRL-inc5-free']=inc_free(5); sp['CTRL-common5-free']=desc_free(5)
    sp['CTRL-cap42']=two_cap(4,2); sp['CTRL-cap33']=two_cap(3,3); sp['CTRL-cap40']=two_cap(4,0); sp['CTRL-cap10-k8']=two_cap(10,0,8,True); sp['CTRL-direct9-k8']=antichain(9,8)
    sp['CTRL-parent32']=parent(3,2); sp['CTRL-parent22']=parent(2,2)
    sp['CTRL-common1']=common((1,1),1,'chain'); sp['CTRL-common2anti']=common((1,1),2,'antichain')
    sp['CTRL-nest9']=nested(9,P(9),[]); sp['CTRL-inc5']=nested(6,P(5),[(i,5) for i in range(5)])
    sp['CTRL-common5']=nested(7,[(i,j) for i in (0,1) for j in range(2,7)]+list(itertools.combinations(range(2,7),2)),[(0,1)])
    sp['CTRL-ext27to31']=extension(q,4); sp['CTRL-chain2']=chain2()
    return sp
if __name__=='__main__':
    out=sys.argv[1]; os.makedirs(out,exist_ok=True)
    sp=all_specs()
    for k,s in sp.items(): open(os.path.join(out,k+'.spec'),'w').write(s.text())
    print(len(sp),'specifications')
