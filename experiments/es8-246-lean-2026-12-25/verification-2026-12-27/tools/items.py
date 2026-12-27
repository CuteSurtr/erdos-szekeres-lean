"""items.py: proofs.tsv = every entry of the four PUBLIC tables of the clone (family, id, SHA-256 of text, SHA-256 of proof) with a stored proof file.
The file is only a candidate here; check.py compares the hash of the bytes that the checkers read with the public table."""
import csv,os,glob,re,collections
V='/home/jay/research/data/verify246-20261227'; X=V+'/clone/experiments/'; S='/home/jay/research/data/es8-campaign-20261223/scratch/'
rd=lambda p:list(csv.DictReader(open(X+p),delimiter='\t')); out=[]
old={}
for l in open(S+'W3-10/files.tsv'):
    f=l.rstrip('\n').split('\t'); old[f[0],f[1]]=f[5]
for r in rd('l13-formal-2026-12-17/evidence/verdicts.tsv'): out.append((r['family'],r['id'],r['cnf_sha256'],r['lrat_sha256'],old[r['family'],r['id']]))
def first(*c):
    for p in c:
        for q in (p,p+'.zst'):
            if os.path.exists(q): return q
    raise SystemExit(('missing',c))
for r in rd('es8-248-lean-2026-12-24/evidence/verdicts248.tsv'):
    n=r['id']; p=first(S+f'W2-08/cert/{n}.lrat') if n.startswith('label') else first(S+'W4-12/five.lrat') if n=='lockText' else first(S+f'W4-18/cert/{n}.lrat',S+f'W4-26/cert/{n}.lrat',S+f'W1-02/cert/{n}.lrat')
    out.append(('248 '+r['family'],n,r['cnf_sha256'],r['lrat_sha256'],p))
for r in rd('es8-247-lean-2026-12-25/evidence/verdicts247.tsv'): out.append(('247 ends',r['id'],r['cnf_sha256'],r['lrat_sha256'],first(*(d+r['id']+s+'.lrat' for d in (S+'W4-26b/cert/',S+'P25-3/lrat/') for s in ('','_1')))))
pr={os.path.basename(p)[:16]:p for p in glob.glob(S+'W4-23/runM1h2*/proofs/*.lrat.zst')}
for r in rd('es8-246-lean-2026-12-25/evidence/verdicts246.tsv'): out.append(('246 mid',r['id'],r['cnf_sha256'],r['lrat_sha256'],pr[r['cnf_sha256'][:16]]))
assert len(out)==5917 and len({o[2] for o in out})==5910 and all(re.fullmatch('[0-9a-f]{64}',h) for o in out for h in o[2:4]) and all(os.path.exists(o[4]) for o in out)
with open(V+'/proofs.tsv','w') as f:
    for o in out: f.write('\t'.join(o)+f'\t{os.path.getsize(o[4])}\n')
c=collections.Counter(); 
for o in out: c[o[0]]+=os.path.getsize(o[4])
n=collections.Counter(o[0] for o in out); print({k:(n[k],round(c[k]/1e9,2)) for k in n},'different texts',len({o[2] for o in out}))
