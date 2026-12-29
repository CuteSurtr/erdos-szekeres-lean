"""final.py: everything the Lean theorems need, counted once more at the end. Prints ALL_OK only if every line is complete.
(1) cover53.json (written by cover53.py --hash just before): 609 leaves with cake_lpr verdict, subset and clause check; (2) second checker lrats for the same 609 files; (3) l16cert: the same 609 files belong to Lean's formula of that leaf;
(4) November's 629 row texts: cake_lpr today, lrats on 27 December; (5) the 5,812 public texts that the 245 theorem uses: both checkers on 27 December."""
import json,hashlib,re,subprocess,os,glob
C='/home/jay/research/data/es8-cap53-20261228/'; O='/home/jay/research/data/es8-4h-20261228/'; ids=[l.split('\t')[1] for l in open(C+'freeze/cubes.tsv')]; R=json.load(open(C+'cover53.json')); ok=True
def line(name,n,of,extra=''):
    global ok; ok&=n==of; print(f'{name}: {n} of {of}',extra)
line('1 leaves with cake_lpr verdict and clause checks',len(R),609,str({k:sum(v[0]==k for v in R.values()) for k in ('pilot','symmetry','campaign')}))
def second(i):
    Z=[open(f).read().split() for f in (C+'second/out/'+i,C+'second/out2/'+i) if os.path.exists(f)]   # out2: second certificate of the one pilot cube that has two
    return any(z[0]=='SECOND_OK' and z[1]==R[i][1] for z in Z)
line('2 second checker lrats, same formula hash',sum(second(i) for i in ids if i in R),609)
B={}
for l in open(C+'bind.tsv'):
    i,n,h,v=l.split(); assert v=='CERT_BOUND' and ids[int(n)]==i; B.setdefault(i,set()).add(h)
for l in open(C+'lean/log/cert_pilot.out'):
    m=re.match(r'(\S+) leaf (\d+) .* CERT_BOUND$',l)
    if m: B.setdefault(ids[int(m[2])],set()).add(hashlib.sha256(open(m[1],'rb').read()).hexdigest())   # one pilot cube has two certificates
line('3 bound to the Lean formula of the leaf, same formula hash',sum(R[i][1] in B.get(i,()) for i in ids if i in R),609)
P={}
for l in open('/home/jay/research/data/verify246-20261227/RESULT.tsv'):
    z=l.rstrip('\n').split('\t')
    if z[0]!='list': P[(z[0],z[1])]=(z[3],z[5]=='s VERIFIED UNSAT' and z[6].startswith('s VERIFIED UNSAT') and z[9]=='OK')
A={z[1] for f in glob.glob(C+'rows/again.*.tsv') for z in [l.rstrip('\n').split('\t') for l in open(f)] if z[4]=='ACCEPT'}
row=[v for k,v in P.items() if k[0] in ('n66tmpl','n66core')]; line('4 row texts: cake_lpr today and both checkers on 27 December',sum(h in A and g for h,g in row),629)
T=[l.rstrip('\n').split('\t') for l in open(C+'lean/ES245_TEXTS.tsv')][1:]; st=[t for t in T if t[3]=='stays']; line('5 public texts used by the 245 theorem, both checkers',sum(P.get((t[0],t[1]))==(t[4],True) for t in st),5812,f'(fall away: {len(T)-len(st)})')
print('ALL_OK' if ok else 'NOT COMPLETE')
