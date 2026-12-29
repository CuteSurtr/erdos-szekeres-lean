# own hash of all 609 texts: header + geometry + units + tail, compared with texts_L16.sha256
import hashlib,threading,sys
F=sys.argv[1]; S=988541; T=open(F+'/tail_L16.txt','rb').read(); nt=T.count(b'\n')
Q=[[tuple(map(int,z.split(':'))) for z in l.rstrip().split('\t')[2].split(',')] for l in open(F+'/cubes.tsv')]
want=[l.split()[0] for l in open(F+'/texts_L16.sha256')]; ks=sorted({len(c) for c in Q}); print('lengths',ks)
h={k:hashlib.sha256(f'p cnf 1647530 {39017853+2+k+nt}\n'.encode()) for k in ks}
def go(k):
    with open(F+'/geometry.txt','rb') as f:
        while b:=f.read(1<<24): h[k].update(b)
sem=threading.Semaphore(6)
def g(k):
    with sem: go(k)
th=[threading.Thread(target=g,args=(k,)) for k in ks]; [t.start() for t in th]; [t.join() for t in th]
ok=0
for c,w in zip(Q,want):
    x=h[len(c)].copy(); x.update((f'{S} 0\n{S+1} 0\n'+''.join(f'{S+s if b else -S-s} 0\n' for s,b in c)).encode()+T); ok+=x.hexdigest()==w
print('texts equal to the listed sha256:',ok,'of',len(want),len(Q))
