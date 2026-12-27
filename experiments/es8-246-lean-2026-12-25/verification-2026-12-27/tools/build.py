"""build.py OUT MODULE... : compile the import closure of the modules from src/ and clone/ErdosSzekeres into OUT, in dependency order, in parallel.
Only the toolchain and the pinned Mathlib packages (packages/) are taken as compiled. J processes at most, the sum of the planned private memory stays
below MEM MB. build.tsv: module, SHA-256 of source and olean, seconds, peak MB, exit code. A finished module is skipped on a restart only if its line fits."""
import concurrent.futures as cf, hashlib, os, re, subprocess, sys, threading, time
V='/home/jay/research/data/verify246-20261227'; TC='/home/jay/.elan/toolchains/leanprover--lean4---v4.24.0'; J=int(os.environ.get('J','20')); MEM=int(os.environ.get('MEM','29000'))
out=os.path.abspath(sys.argv[1]); os.makedirs(out+'/log',exist_ok=True); PK=('aesop','batteries','importGraph','LeanSearchClient','mathlib','plausible','proofwidgets','Qq')
LP=':'.join([out,TC+'/lib/lean']+[f'{V}/packages/{p}/.lake/build/lib/lean' for p in PK])
def path(m): return (V+'/clone/' if m.split('.')[0]=='ErdosSzekeres' else V+'/src/')+m.replace('.','/')+'.lean'
def real(m):
    r=os.path.realpath(path(m)); rel=m.replace('.','/')+'.lean'; assert r.endswith('/'+rel) and r.startswith(V+'/clone/'),r; return r[:-len(rel)-1],r
sha=lambda p:hashlib.sha256(open(p,'rb').read()).hexdigest()
dep={}
def walk(m):
    st=[m]
    while st:
        m=st.pop()
        if m in dep: continue
        L=re.findall(r'^(?:public )?import +(?:all )?([\w.]+)',re.sub(r'(?s)/-.*?-/','',open(path(m)).read()),re.M)
        for x in L: assert os.path.exists(path(x)) or x.split('.')[0] in ('Mathlib','Std','Lean','Init','Batteries','Aesop','Qq'),(m,x)
        dep[m]=[x for x in L if os.path.exists(path(x))]; st+=dep[m]
for m in sys.argv[2:]: walk(m)
plan={l.split('\t')[0]:(float(l.split('\t')[1]),int(l.split('\t')[2])) for l in open(V+'/plan.tsv')}
cost={m:max(700,plan.get(m,(30,5500))[1]-2300) for m in dep}   # the compiled Mathlib files are mapped and shared: about 2.3 GB of each RSS
ht={}
def h(m):
    if m not in ht: ht[m]=0; ht[m]=plan.get(m,(30,0))[0]+max([0]+[h(x) for x in users[m]])
    return ht[m]
users={m:[] for m in dep}
for m in dep:
    for x in dep[m]: users[x].append(m)
sys.setrecursionlimit(10000)
old={}
if os.path.exists(out+'/build.tsv'):
    for l in open(out+'/build.tsv'):
        f=l.rstrip('\n').split('\t')
        if len(f)==6 and f[5]=='0': old[f[0]]=f
lock=threading.Lock(); rebuilt=set()
def one(m):
    rr,p=real(m); o=f"{out}/{m.replace('.','/')}.olean"; s=sha(p)
    if m in old and old[m][1]==s and os.path.exists(o) and sha(o)==old[m][2] and not set(dep[m])&rebuilt: return 0
    os.makedirs(os.path.dirname(o),exist_ok=True); lg=f'{out}/log/{m}.out'; t=time.time()
    r=subprocess.run(['/usr/bin/time','-o',lg+'.time','-f','%M',TC+'/bin/lean','-j1','-s','65536','-R',rr,'-o',o,p],env={'HOME':os.environ['HOME'],'PATH':'/usr/bin:/bin','LEAN_PATH':LP},stdout=open(lg,'w'),stderr=subprocess.STDOUT,cwd=rr)
    mb=int(open(lg+'.time').read().split()[-1])//1024
    with lock:
        rebuilt.add(m)
        with open(out+'/build.tsv','a') as f: f.write(f"{m}\t{s}\t{sha(o) if r.returncode==0 else '-'}\t{time.time()-t:.1f}\t{mb}\t{r.returncode}\n"); f.flush(); os.fsync(f.fileno())
    return r.returncode
if __name__=='__main__':
    print(len(dep),'modules',sum(m.startswith('ErdosSzekeres') for m in dep),'of the library',flush=True)
    if os.environ.get('DRY'): sys.exit()
    todo=set(dep); ok=set(); bad=[]; run={}; use=0
    with cf.ThreadPoolExecutor(J) as ex:
        while todo or run:
            if not bad:
                for m in sorted((x for x in todo if all(d in ok for d in dep[x])),key=lambda x:-h(x)):
                    if len(run)<J and (use+cost[m]<=MEM or not run): todo.discard(m); use+=cost[m]; run[ex.submit(one,m)]=m
            if not run: break
            for f in cf.wait(run,return_when=cf.FIRST_COMPLETED).done:
                m=run.pop(f); use-=cost[m]
                if f.result()==0: ok.add(m)
                else: bad.append(m); print('FAILED',m,flush=True)
    print('OK' if not bad and len(ok)==len(dep) else 'NOT OK',len(ok),'of',len(dep),'rebuilt',len(rebuilt)); sys.exit(1 if bad else 0)
