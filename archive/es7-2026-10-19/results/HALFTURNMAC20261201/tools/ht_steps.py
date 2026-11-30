#!/usr/bin/env python3
"""One step of one half-turn case.  usage: ht_steps.py solve|trim|finish NAME SECONDS   (called by ht_queue.py)"""
import hashlib,json,lzma,os,re,shutil,subprocess,sys,tarfile,time
from collections import defaultdict
from pathlib import Path
W='<work>'; P='<repository>'
sys.path.insert(0,P+'/research/c2')
BASE=16653336; VARS=838032; PAGE=8192; NB=(BASE+PAGE-1)//PAGE
TOOLS={k:f'{W}/tools/{k}' for k in ('cadical','lrat-trim','cake_lpr')}
WANT={'cadical':'e12ecc8ce8a489394a2b7411e3fa264f037e4ceb2e615bab534158e19d04ac01','lrat-trim':'fcb4fef7d7572ee3e1e9907efc3c471919845f0718637f59cc8d556534cb3b5a','cake_lpr':'2fee767af4478ed817f8bdf6feea5866e5e59f1f67c2a4477e98ee961612881d'}
def sha(p):
    h=hashlib.sha256()
    with open(p,'rb') as f:
        while b:=f.read(1<<22): h.update(b)
    return h.hexdigest()
def put(path,obj):
    t=str(path)+'.tmp'
    with open(t,'w') as f: json.dump(obj,f,indent=1); f.write('\n'); f.flush(); os.fsync(f.fileno())
    os.replace(t,path)
step,name=sys.argv[1],sys.argv[2]; limit=int(sys.argv[3]) if len(sys.argv)>3 else 10800
case=next(c for c in json.load(open(W+'/plan.json'))['cases'] if c['name']==name)
d=Path(f'{W}/run/{name}'); d.mkdir(parents=True,exist_ok=True); st=d/'state.json'
S=json.loads(st.read_text()) if st.exists() else {}
def build():
    h=hashlib.sha256()
    with open(f'{W}/central34-base.cnf','rb') as s,open(d/'input.cnf','wb') as f:
        for l in s:
            if l.startswith(b'p cnf '):
                _,_,v,n=l.split(); assert (int(v),int(n))==(VARS,BASE); l=b'p cnf %d %d\n'%(VARS,BASE+len(case['clauses'])); f.write(l); h.update(l); break
            f.write(l); h.update(l)
        while b:=s.read(1<<22): f.write(b); h.update(b)
        t=''.join(' '.join(map(str,c))+' 0\n' for c in case['clauses']).encode(); f.write(t); h.update(t)
    return h.hexdigest()
if step=='solve':
    for k in TOOLS: assert sha(TOOLS[k])==WANT[k],k
    for f in ('raw.fifo','raw.lrat.zst'): 
        if (d/f).exists(): (d/f).unlink()
    cnf=build(); rh={r['cnf_sha256'] for r in case['recorded'] if r['cnf_sha256']}
    assert not rh or cnf in rh, f'CNF hash {cnf} differs from the records {rh}'
    os.mkfifo(d/'raw.fifo'); t=time.time()
    p=subprocess.Popen([TOOLS['cadical'],'-q','-t',str(limit),'--lrat','--binary=false',str(d/'input.cnf'),str(d/'raw.fifo')],stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    z=subprocess.Popen(['zstd','-q','-1','-T1','-f','-o',str(d/'raw.lrat.zst')],stdin=subprocess.PIPE)
    h=hashlib.sha256(); n=0
    with open(d/'raw.fifo','rb',buffering=0) as s:
        while b:=s.read(1<<22): h.update(b); n+=len(b); z.stdin.write(b)
    z.stdin.close(); out=p.stdout.read().decode(errors='replace'); p.wait(); assert z.wait()==0; (d/'raw.fifo').unlink()
    S=dict(cnf_sha256=cnf,cnf_matches_record=bool(rh),solver_rc=p.returncode,solver_line=[l for l in out.splitlines() if l.startswith('s ')],solve_s=round(time.time()-t,1),raw_bytes=n,raw_sha256=h.hexdigest(),zst_bytes=(d/'raw.lrat.zst').stat().st_size,
           proof_matches_record=[dict(path=r['path'],line=r['line'],cake_lpr=r['cake_lpr'],lrat_check=r['lrat_check']) for r in case['recorded'] if r['proof_sha256']==h.hexdigest()])
    put(st,S)
    if p.returncode==10: open(W+'/SAT_FOUND','a').write(name+'\n'); sys.exit('SATISFIABLE answer: kept '+str(d))
    sys.exit(0 if p.returncode==20 and 's UNSATISFIABLE' in S['solver_line'] else f'no UNSAT result rc {p.returncode}')
if step=='trim':
    t=time.time(); z=subprocess.Popen(['zstd','-q','-dc',str(d/'raw.lrat.zst')],stdout=subprocess.PIPE)
    q=subprocess.run([TOOLS['lrat-trim'],'-a','-f',str(d/'input.cnf'),'-',str(d/'trim.lrat')],stdin=z.stdout,capture_output=True,text=True); z.stdout.close(); z.wait()
    ok=q.returncode==20 and 's VERIFIED' in q.stdout.splitlines()
    S.update(trim_s=round(time.time()-t,1),trim_verified=ok,trim_bytes=(d/'trim.lrat').stat().st_size if ok else 0); put(st,S)
    if not ok: sys.exit('lrat-trim failed '+(q.stdout+q.stderr)[-400:])
    (d/'raw.lrat.zst').unlink(); sys.exit(0)
assert step=='finish'
from select_core import restrict
t0=time.time()
if (d/'trim.lrat').exists(): core,der=restrict(d/'input.cnf',d/'trim.lrat',d); (d/'trim.lrat').unlink()
else:   # a complete core left by an interrupted run: counts from the files themselves
    core=int(open(d/'core.cnf').readline().split()[3]); der=sum(1 for l in open(d/'core.lrat') if l.split(None,2)[1]!='d')
# every core clause is the clause of the full formula at its recorded position
pos=list(map(int,(d/'positions.txt').read_text().split())); assert pos==sorted(set(pos)) and len(pos)==core
it=iter(pos); nx=next(it,None); k=0
with open(d/'input.cnf','rb') as full,open(d/'core.cnf','rb') as c:
    assert c.readline()==b'p cnf %d %d\n'%(VARS,core)
    for l in full:
        if l[:1] in b'cp': continue
        if k==nx:
            assert c.readline()==l,k
            nx=next(it,None)
        k+=1
    assert nx is None and not c.read(1) and k==BASE+len(case['clauses'])
S.update(core_clauses=core,derived_clauses=der,restrict_s=round(time.time()-t0,1))
t=time.time(); out=''
for heap in (2000,6000,12000):
    q=subprocess.run([TOOLS['cake_lpr'],f'--CML_HEAP_SIZE={heap}','--CML_STACK_SIZE=1000',str(d/'core.cnf'),str(d/'core.lrat')],capture_output=True,text=True); out=q.stdout
    if 'exhausted' not in out+q.stderr: break
S.update(cake_line=[l for l in out.splitlines() if l.startswith('s ')],cake_heap_mb=heap,cake_s=round(time.time()-t,1)); put(st,S)
if 's VERIFIED UNSAT' not in out.splitlines(): sys.exit('cake_lpr did not accept: '+(out+q.stderr)[-300:])
# Lean: native check of the core against the text of the complete formula (base pages are shared)
t=time.time(); L=d/'lean'; shutil.rmtree(L,ignore_errors=True); L.mkdir(); B=json.load(open(W+'/leanbase/base.json'))
env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(L),W+'/leanbase',open(W+'/leanbase/lean_path.txt').read().strip()]),LEAN_NUM_THREADS='1')
def comp(m):
    q=subprocess.run([B['lean'],'-j1','-DwarningAsError=true','-o',m+'.olean',str(L/(m+'.lean'))],cwd=L,env=env,capture_output=True,text=True)
    if q.returncode: sys.exit(f'lean {m}: '+(q.stdout+q.stderr)[-600:])
    return q.stdout
(L/'units.txt').write_text(''.join(' '.join(map(str,c))+' 0\n' for c in case['clauses']))
gr=defaultdict(list)
for q in pos: (gr[NB+(q-BASE)//PAGE].append((q-BASE)%PAGE) if q>=BASE else gr[q//PAGE].append(q%PAGE))
(L/'groups.txt').write_text(''.join(' '.join(map(str,[b,*ix]))+'\n' for b,ix in gr.items()))
parts=[]; pend=[]; buf=bytearray()
def flush_part():
    if not pend: return
    m=f'HTProof{len(parts)}'; (L/(m+'.lean')).write_text(f'import Init\nnamespace {m}\ndef pages : List String := [\n'+',\n'.join(f'(include_str "{p}")' for p in pend)+f'\n]\nend {m}\n'); comp(m); parts.append(m); pend.clear()
def flush_page():
    p=f'proof-{len(parts)}-{len(pend)}.txt'; (L/p).write_bytes(buf); buf.clear(); pend.append(p)
    if len(pend)==4: flush_part()
for l in open(d/'core.lrat','rb'):
    if buf and len(buf)+len(l)>(4<<20): flush_page()
    buf.extend(l)
if buf: flush_page()
flush_part(); ns='HT34.F'+S['cnf_sha256']
(L/'HTChecked.lean').write_text('import ErdosSzekeres.HalfTurn.Refutation\nimport HT34Base\n'+''.join(f'import {m}\n' for m in parts)+f'''namespace {ns}
open Std.Sat ErdosSzekeres.HalfTurn.Dimacs
def units : Array String := #[include_str "units.txt"]
private def groups := readPositions (include_str "groups.txt")
private def proofPages : List String := {" ++ ".join(m+".pages" for m in parts)}
theorem unsat : CNF.Unsat (formula (HT34Base.pages ++ units)) := by
  apply unsat_of_selected_pages _ groups proofPages
  native_decide
end {ns}
'''); comp('HTChecked')
(L/'HTReadback.lean').write_text(f'import HTChecked\nassert_no_sorry {ns}.unsat\n#print axioms {ns}.unsat\n'); ax=' '.join(comp('HTReadback').split())
m=re.search(r"'%s\.unsat' depends on axioms: \[([^\]]*)\]"%re.escape(ns),ax); assert m,ax
axioms=sorted(x.strip() for x in m.group(1).split(','))
assert set(axioms)<={'propext','Classical.choice','Quot.sound','Lean.ofReduceBool','Lean.trustCompiler'},axioms
S.update(lean_s=round(time.time()-t,1),lean_theorem=ns+'.unsat',lean_axioms=axioms,lean_statement='CNF.Unsat (formula (HT34Base.pages ++ units))')
t=time.time(); files={n:dict(sha256=sha(d/n),bytes=(d/n).stat().st_size) for n in ('positions.txt','core.cnf','core.lrat')}
bun=d/(name+'.tar.xz')
with tarfile.open(bun,'w:xz',format=tarfile.USTAR_FORMAT,preset=6) as tf:
    for n in files:
        i=tarfile.TarInfo(n); i.size=files[n]['bytes']; i.mode=0o644
        with open(d/n,'rb') as f: tf.addfile(i,f)
S.update(files=files,bundle_sha256=sha(bun),bundle_bytes=bun.stat().st_size,bundle_s=round(time.time()-t,1))
with tarfile.open(bun,'r:xz') as tf:   # read the bundle back
    for e in tf.getmembers(): assert hashlib.sha256(tf.extractfile(e).read()).hexdigest()==files[e.name]['sha256']
rec=case['recorded'][0]
out=dict(name=name,kind=case['kind'],orbit=case['orbit'],members=case['members'],verified=time.strftime('%FT%T%z'),machine='Mac (Apple M5 Pro)',tools=WANT,record_commit=json.load(open(W+'/plan.json'))['commit'],recorded=case['recorded'],result=S,
     case={**({'units':[c[0] for c in case['clauses']]} if case['kind']=='orbit' else {'clauses':case['clauses']}),'formula_sha256':S['cnf_sha256'],'raw_lrat_sha256':S['raw_sha256'],'raw_lrat_bytes':S['raw_bytes'],'core_clauses':core,'derived_clauses':der,'files':files,'bundle_sha256':S['bundle_sha256']})
shutil.copyfile(bun,f'{W}/bundles/{name}.tar.xz.tmp'); assert sha(f'{W}/bundles/{name}.tar.xz.tmp')==S['bundle_sha256']; os.replace(f'{W}/bundles/{name}.tar.xz.tmp',f'{W}/bundles/{name}.tar.xz')
put(f'{W}/receipts/{name}.json',out); shutil.rmtree(d); sys.exit(0)
