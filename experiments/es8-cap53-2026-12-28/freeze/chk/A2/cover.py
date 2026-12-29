"""cover.py PARTITION.json [WORK]: (1) the leaves cover every assignment of the 70 selectors exactly once; (2) leaves refuted by unit propagation in the symmetry block alone; (3) leaves that need a proof.
With WORK (= the folder work): which leaves have a certificate, see count(); COMPLETE only if every leaf has one."""
import sys,os,json,hashlib,itertools
from fractions import Fraction
from chk import symmetry,counter,S0,A2
def refuted(cube,cl):
    a={S0,S0+1}|{S0+s if b else -S0-s for s,b in cube}; ch=True
    while ch:
        ch=False
        for c in cl:
            if any(x in a for x in c): continue
            f=[x for x in c if -x not in a]
            if not f: return True
            if len(f)==1: a.add(f[0]); ch=True
    return any(-x in a for x in a)
def exact(P):
    for l in P: assert l and len({s for s,_ in l})==len(l) and all(s in range(2,70) and b in(0,1) for s,b in l),l
    D=[dict(l) for l in P]
    for a,b in itertools.combinations(D,2):
        if not any(s in b and b[s]!=a[s] for s in a): return False,'not disjoint: %s %s'%(a,b)
    t=sum(Fraction(1,2**len(d)) for d in D); return t==1,'sum of 2^-length = %s'%t
def good(r):
    'a result of chk.py that counts: every clause accepted, cake_lpr verdict, level 16, and the row list is A2/rows_ok.json; a missing field = not certified'
    return r.get('certified') is True and r.get('level')==16 and r.get('rows_file_sha256')==hashlib.sha256(open(A2+'rows_ok.json','rb').read()).hexdigest() and str(r.get('cake_lpr')).endswith('s VERIFIED UNSAT') and len(dict(r['cube']))==len(r['cube'])
def text(f): return open(f).read().strip() if os.path.exists(f) else ''
def count(work,chkdir):
    """folders TAG of work that count: cert.txt ends with CERT_OK and names the trim.cnf of the result; check.txt is the output line of the run that wrote chkdir/TAG.json
    (tool/cert.sh may cut the line, so check.txt has to be a beginning of it and 'certified' is read from the complete file)"""
    done={}
    for t in sorted(os.listdir(work)):
        c=text(f'{work}/{t}/cert.txt').split('\n'); k=text(f'{work}/{t}/check.txt'); j=text(f'{chkdir}/{t}.json')
        if c[-1]!='CERT_OK' or not k or not j: continue
        r=json.loads(j); line=json.dumps({a:(len(b) if a=='rows_unjustified' else b) for a,b in r.items()})
        if good(r) and line.startswith(k) and any(l.startswith(f"s VERIFIED UNSAT | trim.cnf {r['trim_cnf_sha256']} |") for l in c): done[t]=frozenset(map(tuple,r['cube']))
    return done
def symmetry_only(i):
    'the eight cubes of A2/up: result of chk.py --cake for the file that is there'
    j=text(f'{A2}chk/up/{i}.json'); r=json.loads(j) if j else {}
    return good(r) and r['trim_cnf_sha256']==hashlib.sha256(open(f'{A2}up/{i}/trim.cnf','rb').read()).hexdigest() and i==''.join('ho'[b] for _,b in r['cube']) and [s for s,_ in r['cube']]==[25,12,16,29,17,37]
if __name__=='__main__':
    X=json.load(open(sys.argv[1])); P=[[tuple(z) for z in x['lits']] for x in X]; ok,why=exact(P); sb=symmetry(counter(16)[1])[0]
    up=[x['id'] for x,l in zip(X,P) if refuted(l,sb)]; assert all({(25,0),(29,1),(37,0)}<=set(l) for x,l in zip(X,P) if x['id'] in up)
    print('leaves',len(P),'exact partition:',ok,why,'| refuted by propagation in the symmetry block:',len(up),' '.join(up),'| need a proof:',len(P)-len(up))
    # negative controls: a missing leaf, a leaf twice, a flipped bit must be refused
    q=[list(l) for l in P]; q[0]=q[0][:-1]+[(q[0][-1][0],1-q[0][-1][1])]; assert not exact(P[1:])[0] and not exact(P+[P[3]])[0] and not exact(q)[0]
    json.dump(dict(exact=ok,leaves=len(P),up_refuted=up,need_proof=[x['id'] for x in X if x['id'] not in up]),open('/home/jay/research/data/es8-cap53-20261228/freeze/chk/A2/cover.json','w'),indent=0)
    if len(sys.argv)>2:
        got=count(sys.argv[2],A2+'chk/'); u=set(up)&{i for i in os.listdir(A2+'up') if symmetry_only(i)}
        done=[x['id'] for x,l in zip(X,P) if any(c<=frozenset(l) for c in got.values()) or x['id'] in u]      # a certified cube with fewer literals covers the leaf too
        print(f'certified leaves {len(done)} of {len(P)} ({len(got)} folders in work, {len(u)} by the symmetry block alone) |','COMPLETE' if ok and len(done)==len(P) else 'NOT COMPLETE: no statement about 53')
