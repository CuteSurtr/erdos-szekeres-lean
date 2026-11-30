#!/usr/bin/env python3
"""Exact check of the point sets in constructions.json (integers only, standard library).
Coordinates (u,v) are coefficients in the basis e1=(1,0), e2=(-1/2,sqrt(3)/2), which is positively oriented, so every
orientation is the sign of an integer determinant, and R(u,v)=(-v,u-v) is the rotation through +120 degrees.
For each set: R has order three, general position, the size of the largest subset in convex position (dynamic
programming over the lowest vertex), and the stated containments and incomparabilities of orbit triangles.
usage: check_points.py constructions.json [--dump DIR]   (--dump writes one plain file per set for count_convex)"""
import json,sys,itertools,functools
def det(p,q,r): return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])
def R(p): return (-p[1],p[0]-p[1])
def largest(P):
    best=0
    P=sorted(P,key=lambda p:(p[1],p[0]))
    for i,p in enumerate(P):
        Q=P[i+1:]
        # all points of Q lie in a half-plane of p: sort by angle with exact determinants
        Q=sorted(Q,key=functools.cmp_to_key(lambda a,b:-1 if det(p,a,b)>0 else 1))
        n=len(Q); best=max(best,min(n+1,2))
        L=[[0]*n for _ in range(n)]
        for j in range(n):
            for k in range(j):
                m=3
                for h in range(k):
                    if det(Q[h],Q[k],Q[j])>0 and L[h][k]+1>m: m=L[h][k]+1
                L[k][j]=m
                if m>best: best=m
    return best
def inside(x,t): # strictly inside the positively oriented triangle t
    a,b,c=t; return det(a,b,x)>0 and det(b,c,x)>0 and det(c,a,x)>0
def convex6(S):
    # in convex position: no point inside a triangle of the others
    for x in S:
        for t in itertools.combinations([y for y in S if y!=x],3):
            a,b,c=t
            if det(a,b,c)<0: a,b,c=a,c,b
            if inside(x,(a,b,c)): return False
    return True
def main():
    D=json.load(open(sys.argv[1])); dump=sys.argv[3] if len(sys.argv)>3 and sys.argv[2]=='--dump' else None
    allok=True
    for d in D:
        gens=[tuple(x) for x in d['generators']]; K=d['K']
        orb=[]
        for g in gens:
            o=[g,R(g),R(R(g))]; assert R(o[2])==g
            orb.append(o)
        ok=True; msg=[]
        for o in orb:
            if det(*o)<=0: ok=False
        P=[p for o in orb for p in o]
        def relation(i,j):
            a=all(inside(x,orb[i]) for x in orb[j]); b=all(inside(x,orb[j]) for x in orb[i])
            if a: return '>'
            if b: return '<'
            return '|' if convex6(orb[i]+orb[j]) else '?'
        rel={(i,j):relation(i,j) for i in range(len(orb)) for j in range(len(orb)) if i!=j}
        if '?' in rel.values(): ok=False; msg.append('a pair is neither nested nor in convex position')
        c=d['claims']
        for i,j in itertools.combinations(c.get('antichain',[]),2):
            if rel[i,j]!='|': ok=False; msg.append(f'pair {i},{j} is not incomparable')
        ch=c.get('chain',[])
        for x in range(len(ch)-1):
            if rel[ch[x],ch[x+1]]!='>': ok=False; msg.append('chain fails')
        for i,j in c.get('incomparable',[]):
            if rel[i,j]!='|': ok=False; msg.append('incomparability fails')
        for i,j in c.get('contains',[]):
            if rel[i,j]!='>': ok=False; msg.append('containment fails')
        if 'external' in c:
            (a,b),ext=c['external']
            if rel[a,b]!='|': ok=False
            for x in ext:
                if rel[a,x] in '<>' or rel[b,x] in '<>': ok=False; msg.append(f'orbit {x} is comparable with an endpoint')
                # inside the hexagon of a and b: x is in the convex hull of the six points
                six=orb[a]+orb[b]
                for y in orb[x]:
                    if not any(inside(y,t if det(*t)>0 else (t[0],t[2],t[1])) for t in itertools.combinations(six,3)): ok=False; msg.append('outside the hexagon')
        for tag in (['plain'] if d['centre'] in ('no','also') else [])+(['centre'] if d['centre'] in ('yes','also') else []):
            Q=P+([(0,0)] if tag=='centre' else [])
            m=min(abs(det(*t)) for t in itertools.combinations(Q,3)); lg=largest(Q)
            good=m>0 and lg==K-1
            ok=ok and m>0 and lg<K
            msg.append(f'{tag}: {len(Q)} points, min |det| {m}, largest convex subset {lg}')
            if dump:
                with open(f"{dump}/{d['id']}-{tag}.txt",'w') as f:
                    f.write(f'{len(Q)} {K}\n'+''.join(f'{p[0]} {p[1]}\n' for p in Q))
        print(d['id'],'OK' if ok else 'FAILED','|','; '.join(msg)); allok=allok and ok
    print('RESULT','all constructions verified' if allok else 'FAILED')
main()
