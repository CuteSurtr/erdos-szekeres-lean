import random,subprocess,sys,re
F=sys.argv[1]; rnd=random.Random(5); import os
S=os.path.getsize(F); L=[]
with open(F,'rb') as f:
    for i in range(6000):
        f.seek(rnd.randrange(60_000_000) if i%2 else rnd.randrange(S)); f.readline(); l=f.readline().split()
        if l: L.append([int(x) for x in l[:-1]])
out={}
for kind in ('flip','drop'):
    ok=bad=0; keep=[]
    for c in L:
        d=list(c); j=rnd.randrange(len(d))
        if kind=='flip': d[j]=-d[j]
        else: d.pop(j)
        keep.append(d)
    open(f'mut_{kind}.txt','w').write(''.join(' '.join(map(str,d))+' 0\n' for d in keep))
