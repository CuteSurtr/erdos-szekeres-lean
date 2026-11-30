#!/usr/bin/env python3
"""Fresh check of the 519 half-turn certificates regenerated 25-27 Nov 2026 (Mac): bundle hashes = receipt, full formula rebuilt and hashed,
every core clause at its recorded position of the full formula, cake_lpr accepts the core.  Output: regen_cake.jsonl"""
import hashlib,json,os,subprocess,sys,tarfile,tempfile,time
from concurrent.futures import ProcessPoolExecutor
W='<work>'; D="<verification>/Erdős–Szekeres proofs/Archived SAT formulas/Regenerated central34 cases"
BASE=16653336; VARS=838032
def sha(b): return hashlib.sha256(b).hexdigest()
def one(n):
    t=time.time(); r=json.load(open(f'{D}/{n}.json')); c=r['case']; out=dict(name=n,formula_sha256=c['formula_sha256'])
    try:
        bun=open(f'{D}/{n}.tar.xz','rb').read(); assert sha(bun)==c['bundle_sha256'],'bundle hash'
        with tempfile.TemporaryDirectory(dir=W+'/run') as d:
            with tarfile.open(f'{D}/{n}.tar.xz','r:xz') as tf:
                ms=tf.getmembers(); assert sorted(m.name for m in ms)==['core.cnf','core.lrat','positions.txt'] and all(m.isfile() for m in ms)
                for m in ms:
                    b=tf.extractfile(m).read(); assert sha(b)==c['files'][m.name]['sha256'] and len(b)==c['files'][m.name]['bytes'],m.name; open(d+'/'+m.name,'wb').write(b)
            pos=list(map(int,open(d+'/positions.txt').read().split())); assert pos==sorted(set(pos)) and len(pos)==c['core_clauses']
            units=c['units']; h=hashlib.sha256(); it=iter(pos); nx=next(it,None); k=0
            with open(W+'/central34-base.cnf','rb') as f,open(d+'/core.cnf','rb') as core:
                assert core.readline()==b'p cnf %d %d\n'%(VARS,len(pos))
                for l in f:
                    if l.startswith(b'p cnf '): l=b'p cnf %d %d\n'%(VARS,BASE+len(units)); h.update(l); continue
                    h.update(l)
                    if l[:1]==b'c': continue
                    if k==nx:
                        assert core.readline()==l,k
                        nx=next(it,None)
                    k+=1
                for u in units:
                    l=b'%d 0\n'%u; h.update(l)
                    if k==nx:
                        assert core.readline()==l,k
                        nx=next(it,None)
                    k+=1
                assert nx is None and not core.read(1) and k==BASE+len(units)
            assert h.hexdigest()==c['formula_sha256'],'formula hash'
            for heap in (2000,6000):
                q=subprocess.run([W+'/tools/cake_lpr',f'--CML_HEAP_SIZE={heap}','--CML_STACK_SIZE=1000',d+'/core.cnf',d+'/core.lrat'],capture_output=True,text=True)
                if 'exhausted' not in q.stdout+q.stderr: break
            out.update(cake=[l for l in q.stdout.splitlines() if l.startswith('s ')],heap=heap,core_clauses=len(pos),derived=c['derived_clauses'],core_cnf_sha256=c['files']['core.cnf']['sha256'],core_lrat_sha256=c['files']['core.lrat']['sha256'],bundle_sha256=c['bundle_sha256'],lean_theorem=r['theorem'])
            out['ok']='s VERIFIED UNSAT' in q.stdout.splitlines()
    except AssertionError as e: out.update(ok=False,error=str(e))
    out['s']=round(time.time()-t,1); return out
if __name__=='__main__':
    names=sorted(f[:-7] for f in os.listdir(D) if f.endswith('.tar.xz')); done=set()
    if os.path.exists(W+'/regen_cake.jsonl'): done={json.loads(l)['name'] for l in open(W+'/regen_cake.jsonl')}
    names=[n for n in names if n not in done]; os.nice(5)
    with ProcessPoolExecutor(10) as ex, open(W+'/regen_cake.jsonl','a') as f:
        for r in ex.map(one,names): f.write(json.dumps(r)+'\n'); f.flush()
    rows=[json.loads(l) for l in open(W+'/regen_cake.jsonl')]; print(len(rows),'checked',sum(r['ok'] for r in rows),'accepted')
