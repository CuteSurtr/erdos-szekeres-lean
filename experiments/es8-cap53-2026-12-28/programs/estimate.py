"""estimate.py: projection of the WHOLE sum of the order (solver, certification, second check, Lean, lost work), from the finished prefix of the random order; bootstrap over leaves."""
import json,os,random
C='/home/jay/research/data/es8-cap53-20261228/'; J=lambda p:json.load(open(p))
P={x['id']:x['pred'] for x in J(C+'freeze/partition.json')}; have=set(J(C+'have.json')); order=sorted(l.split('\t')[1] for l in open(C+'freeze/cubes.tsv') if l.split('\t')[1] not in have); random.Random(53).shuffle(order)
k=0
while k<len(order) and os.path.exists(C+f'work/{order[k]}/done.json'): k+=1
x=[J(C+f'work/{i}/done.json') for i in order[:k]]; a=[(z['cpu']+z['cert_cpu'],P[z['id']],z['conflicts'],z['rp_bytes']) for z in x]; tot=sum(P[i] for i in order)
r=lambda q,j:sum(z[j] for z in q)/sum(z[1] for z in q)*tot
random.seed(1); b=sorted(r([random.choice(a) for _ in a],0)/3600 for _ in range(2000))
led=sum(float(l.split(',')[3]) for l in open(C+'ledger.csv'))/3600; other=J(C+'heart.json')['other']/3600
dn=[J(C+f'work/{i}/done.json') for i in order if os.path.exists(C+f'work/{i}/done.json')]; leaf=sum(z['cpu']+z['cert_cpu'] for z in dn)/3600; waste=led-sum((J(C+f'work/{i}/solved.json')['cpu'])/3600 for i in order if os.path.exists(C+f'work/{i}/solved.json') )-sum(z['cert_cpu'] for z in dn)/3600
sec=len(os.listdir(C+'second/out')); lean=1.6; per=(other-lean)/max(sec-8,1)
L=r(a,0)/3600; S=per*601; print(f'prefix {k} of {len(order)}; leaves {L:.0f} h (95 % {b[50]:.0f}-{b[1949]:.0f}); second check {S:.0f} h; Lean {lean} h; lost so far {waste:.1f} h; WHOLE SUM {L+S+lean+max(waste,0)+1:.0f} h; used {led+other:.1f} h; conflicts {r(a,2)/1e9:.2f}e9; new certificates {r(a,3)/2**30:.0f} GB')
