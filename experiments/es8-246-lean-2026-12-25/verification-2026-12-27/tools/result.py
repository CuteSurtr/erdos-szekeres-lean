"""result.py: final table. Joins coverage.tsv (one line per entry of the theorem) with the checker results q/*.res and with the four PUBLIC tables, all read again.
Writes RESULT.tsv (5,917 lines) and prints the counts. Nothing is taken from the queue files: text hash, proof hash and both verdicts come from the result lines."""
import os,csv,collections,hashlib,sys
V='/home/jay/research/data/verify246-20261227'; X=V+'/clone/experiments/'
pub={}; n=0
for p in ('l13-formal-2026-12-17/evidence/verdicts.tsv','es8-248-lean-2026-12-24/evidence/verdicts248.tsv','es8-247-lean-2026-12-25/evidence/verdicts247.tsv','es8-246-lean-2026-12-25/evidence/verdicts246.tsv'):
    for r in csv.DictReader(open(X+p),delimiter='\t'): pub.setdefault(r['cnf_sha256'],set()).add(r['lrat_sha256']); n+=1
res={}
for q in ('rows','five','l13cube','mid','n66cube'):
    d=f'{V}/q/{q}.res'
    for k in os.listdir(d) if os.path.isdir(d) else []:
        if k.endswith('.w'): continue
        f=open(f'{d}/{k}').read().rstrip('\n').split('\t'); assert f[0]==k==f[4][:16]; res[f[4]]=f
c=collections.Counter(); m=collections.Counter(); out=[]; t=collections.Counter(); seen=set()
for l in open(V+'/coverage.tsv'):
    fam,i,h,b,_,name=l.rstrip('\n').split('\t'); f=res.get(h)
    ok=bool(f) and f[3]=='ACCEPTED' and f[6]=='s VERIFIED UNSAT' and f[7].startswith('s VERIFIED UNSAT steps ') and pub.get(h)=={f[5]}
    (c if ok else m)[fam]+=1; out.append('\t'.join([fam,i,name,h,f[5] if f else '-',f[6] if f else '-',f[7] if f else '-',f[8] if f else '-',f[12] if f else '-','OK' if ok else 'MISSING']))
    if ok and h not in seen: seen.add(h); t['bytes']+=int(f[8]); t['sec']+=float(f[9]); t['steps']+=int(f[7].rsplit(' ',1)[1])
if '-w' in sys.argv: open(V+'/RESULT.tsv','w').write('list\tindex\tpublic_id\ttext_sha256\tproof_sha256\tcake_lpr\tlrats\tproof_bytes\tchecked_KST\tstate\n'+'\n'.join(out)+'\n')
print('public table rows',n,'entries',len(out),'accepted by both checkers',sum(c.values()),'missing',sum(m.values()),'different texts accepted',len(seen),dict(t)); print('accepted',dict(c)); print('missing',dict(m))
