import os,subprocess,json,shutil
from pathlib import Path
W='<work>'; d=Path(W+'/run/pilot_P1_2-3-6'); L0=d/'lean'; B=json.load(open(W+'/leanbase/base.json'))
lines=(d/'core.lrat').read_text().splitlines()
empt=[i for i,l in enumerate(lines) if l.split()[1]=='0']; print('lines',len(lines),'empty-clause lines at',empt,'last line kind',lines[-1].split()[1])
a=[l for i,l in enumerate(lines) if i not in empt]; (d/'t2.lrat').write_text('\n'.join(a)+'\n')
q=subprocess.run([W+'/tools/cake_lpr',str(d/'core.cnf'),str(d/'t2.lrat')],capture_output=True,text=True); print('2 without the empty clause: cake accepts',('s VERIFIED UNSAT' in q.stdout.splitlines()), q.stdout.strip()[-80:])
L=d/'ctl_e'; shutil.rmtree(L,ignore_errors=True); shutil.copytree(L0,L,ignore=shutil.ignore_patterns('*.olean')); (L/'proof-0-0.txt').write_text('\n'.join(a)+'\n')
env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(L),W+'/leanbase',open(W+'/leanbase/lean_path.txt').read().strip()]))
for m in ('HTProof0','HTChecked'):
    q=subprocess.run([B['lean'],'-j1','-DwarningAsError=true','-o',m+'.olean',str(L/(m+'.lean'))],cwd=L,env=env,capture_output=True,text=True)
print('  lean accepts',q.returncode==0,(q.stdout+q.stderr).strip()[:0])
shutil.rmtree(L)
