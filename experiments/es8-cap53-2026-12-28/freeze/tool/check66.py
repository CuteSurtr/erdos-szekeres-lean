"""Separate check of a sign map by explicit enumeration (no dynamic programming, no code shared with sm.cpp).  check66.py FILE.map ...
Definition: colours cap (0) / cup (1) of all triples i<j<k; in every quadruple a<b<c<d the colours abc, abd, acd, bcd change at most once; a chain = points whose consecutive triples have one colour.
Accepts iff no chain has 6 points and no cap and cup with common ends have together 8 points (with chains of at most 5 points: a 5-cap and a 5-cup with the same first and last point)."""
import sys, itertools as it
def check(n,col):
    for a,b,c,d in it.combinations(range(n),4):
        s=(col(a,b,c),col(a,b,d),col(a,c,d),col(b,c,d))
        if (s[0]!=s[1])+(s[1]!=s[2])+(s[2]!=s[3])>1: return 'four-point rule fails at %s'%((a,b,c,d),)
    ends={}
    for k in (0,1):
        ch=[(a,b,c) for a,b,c in it.combinations(range(n),3) if col(a,b,c)==k]; size=3
        while ch and size<6:
            for x in ch: ends.setdefault((x[0],x[-1]),{}).setdefault(k,{})[size]=x
            ch=[x+(d,) for x in ch for d in range(x[-1]+1,n) if col(x[-2],x[-1],d)==k]; size+=1
        if ch: return '6-%s %s'%(('cap','cup')[k],ch[0])
    for e,z in ends.items():
        if 0 in z and 1 in z and max(z[0])+max(z[1])-2>=8: return 'octagon %s %s'%(z[0][max(z[0])],z[1][max(z[1])])
    return None
if __name__=='__main__':
    for f in sys.argv[1:]:
        b=open(f,'rb').read(); n=int.from_bytes(b[:4],'little'); assert len(b)==4+n**3; r=check(n,lambda i,j,k:b[4+(i*n+j)*n+k]); print(f.split('/')[-1],'points',n,'ACCEPTED: (6,6)-map without octagon' if r is None else 'REJECTED: '+r,flush=True)
