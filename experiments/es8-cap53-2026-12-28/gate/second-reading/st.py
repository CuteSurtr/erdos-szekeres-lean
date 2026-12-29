"""own definitions: states, domains (written from SPEC, no project code imported)"""
import itertools as it
ST=sorted([f for f in it.product(range(5),repeat=4) if f[0]>=f[1]>=f[2]>=f[3]],key=lambda f:(sum(f),f)); assert len(ST)==70
IX={f:i for i,f in enumerate(ST)}
CE=[frozenset((i+1,j) for i in range(4) for j in range(1,f[i]+1)) for f in ST]
TAU=[CE.index(frozenset((b,a) for a,b in c)) for c in CE]
def dom(s,t):   # labels (a-1,b-1) a pair u<v may have when u has state s, v has state t
    w=max([a for a,b in CE[s]],default=0); h=max([b for a,b in CE[s]],default=0)
    return frozenset(z for z in CE[t]-CE[s] if z[0]<=w+1 and z[1]<=h+1)
DOM=[[dom(s,t) for t in range(70)] for s in range(70)]
S0=988541
