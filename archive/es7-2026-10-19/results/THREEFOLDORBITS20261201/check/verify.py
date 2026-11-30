#!/usr/bin/env python3
"""verify.py VERDICTS.tsv COREDIR WORKDIR [--only ID,ID..] [--no-regenerate]
For every row: SHA-256 of the formula and of the proof; a fresh cake_lpr run (environment variable CAKE_LPR; flags in
CAKE_FLAGS, default --CML_HEAP_SIZE=4000 --CML_STACK_SIZE=1000) that must print exactly the line "s VERIFIED UNSAT";
rows of the first encoder with a specification: the clause check (necessity); rows of the second encoder: the full formula is
built again from the specification, its hash is compared and the core must be a subset of it.
Programs necessity and enc2 are looked up in WORKDIR/bin, specifications in ../specs."""
import sys,os,subprocess,hashlib
HERE=os.path.dirname(os.path.abspath(__file__))
tsv,cores,work=sys.argv[1:4]; only=None; regen=True
a=sys.argv[4:]
while a:
    k=a.pop(0)
    if k=='--only': only=set(a.pop(0).split(','))
    elif k=='--no-regenerate': regen=False
CAKE=os.environ['CAKE_LPR']; FLAGS=os.environ.get('CAKE_FLAGS','--CML_HEAP_SIZE=4000 --CML_STACK_SIZE=1000').split()
def sha(p):
    h=hashlib.sha256()
    with open(p,'rb') as f:
        for b in iter(lambda:f.read(1<<22),b''): h.update(b)
    return h.hexdigest()
rows=[l.rstrip('\n').split('\t') for l in open(tsv)]; head=rows[0]; bad=0; n=0
for r in rows[1:]:
    d=dict(zip(head,r)); i=d['id']
    if only and i not in only: continue
    n+=1; msg=[]
    cnf=os.path.join(cores,i+'.cnf'); lr=os.path.join(cores,i+'.lrat')
    if sha(cnf)!=d['cnf_sha256']: msg.append('CNF HASH DIFFERS')
    if sha(lr)!=d['proof_sha256']: msg.append('PROOF HASH DIFFERS')
    k=subprocess.run([CAKE]+FLAGS+[cnf,lr],capture_output=True,text=True)
    if 's VERIFIED UNSAT' not in k.stdout.split('\n'): msg.append('NOT ACCEPTED: '+(k.stdout+k.stderr).strip()[:120])
    note=''
    sp=os.path.join(HERE,'..','specs',d['spec']) if d['spec']!='-' else None
    if d['encoder']=='first' and sp:
        c=subprocess.run([os.path.join(work,'bin','necessity'),sp,cnf],capture_output=True,text=True)
        if 'RESULT every clause follows from the hypotheses and the axioms' not in c.stdout.split('\n'): msg.append('CLAUSE CHECK FAILED')
        else: note='clause check ok'
    if d['encoder'] in ('second','second-cov') and regen and sp and d['full_formula_sha256']!='-':
        full=os.path.join(work,'full.cnf')
        subprocess.run([os.path.join(work,'bin','enc2'),sp,full],check=True,stdout=subprocess.DEVNULL)
        if sha(full)!=d['full_formula_sha256']: msg.append('REBUILT FORMULA DIFFERS')
        c=subprocess.run([sys.executable,'-I',os.path.join(HERE,'subset.py'),cnf,full],capture_output=True,text=True)
        if c.returncode: msg.append('CORE IS NOT A SUBSET')
        else: note='rebuilt formula ok, core is a subset'
        os.unlink(full)
    print(i,'OK' if not msg else 'FAILED '+'; '.join(msg),note,flush=True); bad+=bool(msg)
print(f'RESULT {n} rows, {bad} failed'); sys.exit(1 if bad else 0)
