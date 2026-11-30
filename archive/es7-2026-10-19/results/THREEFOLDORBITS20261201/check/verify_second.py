#!/usr/bin/env python3
"""verify_second.py VERDICTS.tsv COREDIR WORKDIR   clause check of the second-encoder cores: the variable map is written
by enc2 (or lazy2) from the specification, then necessity checks every clause of the core under that map."""
import sys,os,subprocess
HERE=os.path.dirname(os.path.abspath(__file__)); tsv,cores,W=sys.argv[1:4]; B=os.path.join(W,'bin'); bad=n=0
rows=[l.rstrip('\n').split('\t') for l in open(tsv)]; head=rows[0]
for r in rows[1:]:
    d=dict(zip(head,r))
    if d['encoder'] not in ('second','second-lazy') or d['spec']=='-': continue
    sp=os.path.join(HERE,'..','specs',d['spec']); mp=os.path.join(W,'map.txt'); full=os.path.join(W,'full.cnf')
    if d['encoder']=='second': subprocess.run([os.path.join(B,'enc2'),sp,full,mp],check=True,stdout=subprocess.DEVNULL); os.unlink(full)
    else: subprocess.run([os.path.join(B,'lazy2'),'map',sp],check=True,stdout=open(mp,'w'))
    c=subprocess.run([os.path.join(B,'necessity'),sp,os.path.join(cores,d['id']+'.cnf'),mp],capture_output=True,text=True)
    ok='RESULT every clause follows from the hypotheses and the axioms' in c.stdout.split('\n'); n+=1; bad+=not ok
    l=[x for x in c.stdout.split('\n') if x.startswith('clauses')]
    print(d['id'],'OK' if ok else 'FAILED',l[0] if l else c.stderr.strip()[:120],flush=True); os.unlink(mp)
print(f'RESULT {n} cores, {bad} failed'); sys.exit(1 if bad else 0)
