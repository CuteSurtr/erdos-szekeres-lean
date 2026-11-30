# negative controls on the pilot: each tampered input must be rejected by cake_lpr and by the Lean check
import os,subprocess,json,shutil,re
from pathlib import Path
W='<work>'; d=Path(W+'/run/pilot_P1_2-3-6'); L0=d/'lean'; B=json.load(open(W+'/leanbase/base.json'))
def lean_ok(L):
    env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(L),W+'/leanbase',open(W+'/leanbase/lean_path.txt').read().strip()]))
    for m in sorted(p.stem for p in L.glob('HTProof*.lean'))+['HTChecked']:
        q=subprocess.run([B['lean'],'-j1','-DwarningAsError=true','-o',m+'.olean',str(L/(m+'.lean'))],cwd=L,env=env,capture_output=True,text=True)
        if q.returncode: return False,(q.stdout+q.stderr).strip().splitlines()[0][-110:]
    return True,''
def fresh(tag):
    L=d/('ctl_'+tag); shutil.rmtree(L,ignore_errors=True); shutil.copytree(L0,L,ignore=shutil.ignore_patterns('*.olean')); return L
def cake(core,lrat):
    q=subprocess.run([W+'/tools/cake_lpr',str(core),str(lrat)],capture_output=True,text=True); return 's VERIFIED UNSAT' in q.stdout.splitlines(), q.returncode
print('baseline cake',cake(d/'core.cnf',d/'core.lrat'),'lean',lean_ok(fresh('base')))
lines=(d/'core.lrat').read_text().splitlines(); 
# 1 drop one derived clause that is used later
k=next(i for i,l in enumerate(lines) if l.split()[1]!='d'); a=lines[:k]+lines[k+1:]
(d/'t1.lrat').write_text('\n'.join(a)+'\n'); L=fresh('drop'); (L/'proof-0-0.txt').write_text('\n'.join(a)+'\n'); print('1 dropped derivation: cake',cake(d/'core.cnf',d/'t1.lrat'),'lean',lean_ok(L))
# 2 truncate the empty clause
(d/'t2.lrat').write_text('\n'.join(lines[:-1])+'\n'); L=fresh('trunc'); (L/'proof-0-0.txt').write_text('\n'.join(lines[:-1])+'\n'); print('2 missing empty clause: cake',cake(d/'core.cnf',d/'t2.lrat'),'lean',lean_ok(L))
# 3 flip the sign of one cube unit in the formula text
u=(L0/'units.txt').read_text().splitlines(); pos=[int(x) for x in (d/'positions.txt').read_text().split()]; used=[p-16653336 for p in pos if p>=16653336]
j=used[0]; v=u[:]; v[j]=str(-int(v[j].split()[0]))+' 0'; L=fresh('flip'); (L/'units.txt').write_text('\n'.join(v)+'\n'); print('3 flipped cube literal',j,': lean',lean_ok(L))
c=(d/'core.cnf').read_text().splitlines(); (d/'t3.cnf').write_text('\n'.join(c[:-1]+[str(-int(c[-1].split()[0]))+' 0'])+'\n'); print('  flipped last core unit: cake',cake(d/'t3.cnf',d/'core.lrat'))
# 4 shift one selected position
g=(L0/'groups.txt').read_text().splitlines(); r=g[0].split(); r[1]=str(int(r[1])+1 if str(int(r[1])+1) not in r[1:] else int(r[1])+2); L=fresh('pos'); (L/'groups.txt').write_text('\n'.join([' '.join(r)]+g[1:])+'\n'); print('4 shifted position: lean',lean_ok(L))
for x in d.glob('ctl_*'): shutil.rmtree(x)
