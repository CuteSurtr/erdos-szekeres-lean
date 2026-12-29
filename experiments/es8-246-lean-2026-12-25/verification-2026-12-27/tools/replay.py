"""replay.py LIST: ReplayAll.lean on every module of LIST (one Lean process per group), J processes, planned private memory below MEM MB. replay.tsv: module, SHA-256 of olean, seconds of the group, peak MB, line of Lean"""
import concurrent.futures as cf,hashlib,os,re,subprocess as sp,sys,threading,time
V='/home/jay/research/data/verify246-20261227'; J=int(os.environ.get('J','20')); MEM=int(os.environ.get('MEM','29000')); L=open(sys.argv[1]).read().split(); O=sys.argv[1]+'.tsv'; os.makedirs(V+'/log/replay',exist_ok=True)
env=dict(os.environ); env['LEAN_PATH']=re.search(r'LEAN_PATH=(\S+)',open(V+'/env.sh').read())[1]; LP=env['LEAN_PATH'].split(':')+['/home/jay/.elan/toolchains/leanprover--lean4---v4.24.0/lib/lean']
def ol(m): return next(p for p in (f"{d}/{m.replace('.','/')}.olean" for d in LP) if os.path.exists(p))
b={l.split('\t')[0]:int(l.split('\t')[4]) for l in open(V+'/olean/build.tsv')}
SKIP=set(os.environ.get('SKIP','').split(','))
done={l.split('\t')[0] for l in open(O)} if os.path.exists(O) else set(); todo=[m for m in L if m not in done and m not in SKIP]
LIB=not sys.argv[1].endswith('mods.project'); GS=1     # one module in one process: memory of an earlier module is not given back. Measured for library modules: 1,550 MB, 2 to 3 s
size={m:os.path.getsize(ol(m)) for m in todo}; G=[]; cur=[]; s=0
for m in sorted(todo,key=lambda m:-size[m]):                              # one group: up to 12 small modules
    if m in b and (b[m]>4000 or size[m]>3e6): G.append([m]); continue
    cur.append(m); s+=size[m]
    if len(cur)==GS or s>8e6: G.append(cur); cur=[]; s=0
if cur: G.append(cur)
cost=lambda g:max(900+sum(size[m] for m in g)//150000,(b.get(g[0],0)-2300) if len(g)==1 else 0)
PK={'N857Geo.TripleQuad':9500,'N66R15Geo.Basic':11500,'N66R15Geo.Oct':17000,'Typed.Delete':13500}                    # measured peaks above the estimate
c0=cost; cost=lambda g:max(1500+sum(size[m] for m in g)//150000,PK.get(g[0],0)); YOUNG=1600 if LIB else 2600
REAL=os.environ.get('REAL'); t0={}                    # REAL=1: start a group when the memory now used by the unit, at least 2,600 MB for each group younger than 25 s and its own cost fit into MEM
CG='/sys/fs/cgroup'+open('/proc/self/cgroup').read().strip().split('::')[1]+'/memory.stat'
real=lambda:sum(int(l.split()[1]) for l in open(CG) if l.split()[0] in('anon','shmem'))>>20
lock=threading.Lock(); bad=[]
def one(g):
    t=time.time(); lg=f'{V}/log/replay/{g[0]}'; r=sp.run(['/usr/bin/time','-o',lg+'.time','-f','%M','/home/jay/.elan/toolchains/leanprover--lean4---v4.24.0/bin/lean','-j1','-s','65536','--run',V+'/tools/lean/'+os.environ.get('TOOL','ReplayAll.lean')]+g,env=env,capture_output=True,text=True)
    mb=int(open(lg+'.time').read().split()[-1])//1024; q={l.split()[1]:l for l in r.stdout.splitlines() if l.startswith('REPLAYED ')}
    with lock:
        with open(O,'a') as f:
            for m in g:
                if m in q: f.write('\t'.join([m,hashlib.sha256(open(ol(m),'rb').read()).hexdigest(),f'{time.time()-t:.1f}',str(mb),q[m]])+'\n')
            for l in r.stdout.splitlines():
                if l.startswith('AXIOM '): print(l,flush=True)
        if r.returncode or set(q)!=set(g): bad.append(g); print('FAILED',g,r.returncode,r.stderr[-300:],flush=True)
SF=V+'/log/replay/started.txt'; F=set(open(SF).read().split()) if os.path.exists(SF) else set()      # first modules of the groups that were running when the last run was stopped
hv={g[0] for g in G if g[0] in F}; c1=cost; cost=lambda g:max(c1(g),20000 if g[0] in hv else 0); print('running at the last stop, now with 20 GB reserved each:',sorted(hv),flush=True)
G.sort(key=lambda g:-cost(g)); G=[g for g in G if (len(g)==1)==(os.environ.get('PART')!='small')] if 'PART' in os.environ else G; run={}; use=0; print(len(todo),'modules',len(G),'groups',flush=True)
with cf.ThreadPoolExecutor(J) as ex:
    while G or run:
        i=0
        while i<len(G) and len(run)<J:
            if (real()+sum(max(YOUNG,c) for x,c in t0.values() if time.time()-x<(4 if LIB else 25))+cost(G[i])<=MEM if REAL else use+cost(G[i])<=MEM) or not run: g=G.pop(i); t0[g[0]]=(time.time(),cost(g)); open(SF,'a').write(g[0]+'\n'); use+=cost(g); run[ex.submit(one,g)]=g
            elif LIB: break                                  # equal estimates: the next one would not fit either
            else: i+=1
        for f in cf.wait(run,timeout=.3 if LIB else 2,return_when=cf.FIRST_COMPLETED).done: g=run.pop(f); t0.pop(g[0],None); use-=cost(g); f.result()
print('OK' if not bad else 'NOT OK','groups failed',len(bad),'modules recorded',sum(1 for _ in open(O))); sys.exit(bool(bad))
