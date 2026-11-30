#!/usr/bin/env python3
"""Compile the half-turn base formula once as Lean modules HT34Base.PartNN (pages of 8192 clauses, 24 pages per module)."""
import hashlib,os,subprocess,sys,json
from concurrent.futures import ThreadPoolExecutor
W='<work>'; PROJECT='<repository>'
D=W+'/leanbase'; os.makedirs(D,exist_ok=True)
lp=subprocess.check_output(['lake','env','printenv','LEAN_PATH'],cwd=PROJECT,text=True).strip()
lean=subprocess.check_output(['lake','env','which','lean'],cwd=PROJECT,text=True).strip()
env=dict(os.environ,LEAN_PATH=D+os.pathsep+lp)
PAGE=8192; PER=24
pages=[]; buf=[]; n=0; k=0
with open(W+'/central34-base.cnf','rb') as f:
    for line in f:
        buf.append(line)
        if not line.startswith((b'c',b'p')) and line.strip():
            n+=1
            if n%PAGE==0:
                open(f'{D}/page{k:04d}.txt','wb').write(b''.join(buf)); buf=[]; k+=1
if buf: open(f'{D}/page{k:04d}.txt','wb').write(b''.join(buf)); k+=1
assert n==16653336,n
mods=[]
for a in range(0,k,PER):
    name=f'HT34Base{a//PER:02d}'
    inc=',\n'.join(f'(include_str "page{i:04d}.txt")' for i in range(a,min(a+PER,k)))
    open(f'{D}/{name}.lean','w').write(f'import Init\nnamespace {name}\ndef pages : Array String := #[\n{inc}\n]\nend {name}\n'); mods.append(name)
def comp(m):
    p=subprocess.run([lean,'-j1','-DwarningAsError=true','-o',m+'.olean',f'{D}/{m}.lean'],cwd=D,env=env,capture_output=True,text=True)
    if p.returncode: print(m,p.stdout[-400:],p.stderr[-400:]); 
    return p.returncode
with ThreadPoolExecutor(6) as ex: rc=list(ex.map(comp,mods))
assert not any(rc)
open(f'{D}/HT34Base.lean','w').write(''.join(f'import {m}\n' for m in mods)+'namespace HT34Base\ndef pages : Array String := '+' ++ '.join(m+'.pages' for m in mods)+'\nend HT34Base\n')
assert comp('HT34Base')==0
json.dump({'clauses':n,'pages':k,'modules':mods,'lean':lean},open(D+'/base.json','w'),indent=1)
print('pages',k,'modules',len(mods))
