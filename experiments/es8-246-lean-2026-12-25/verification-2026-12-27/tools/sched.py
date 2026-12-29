"""sched.py MEM_MB CPU: one driver for all checker queues. Starts `check.py q/<queue> <slot> <cpus> <key>` for single items, largest first, so that the planned memory
(cake_lpr heap + estimate for lrats) stays below MEM and the planned CPUs (2 per item) below CPU. A smaller item may overtake a large one that does not fit.
Items with a result are skipped. The queues are read again when a file q/<queue> is new (mkq.py replaces them whole). Any refusal: nothing new is started, exit 2. Ends when a file q/COMPLETE exists and all is done."""
import os,sys,time,subprocess as sp
V='/home/jay/research/data/verify246-20261227'; MEM=int(sys.argv[1]); CPU=int(sys.argv[2]); QS=os.environ.get('ORDER','mid,l13cube,five,rows,n66cube').split(',')      # short items first while another session needs memory in bursts
def need(q,f):       # (memory while lrats reads the text, memory afterwards); measured: 40, then 20 bytes per byte of text
    h=int(f[7]); t=os.path.getsize(f[3])//10**6
    if q=='l13cube' or q=='n66cube' and os.path.getsize(f[5])<8e8: h=min(h,2200)      # measured; the largest N66 proofs need the full heap (1,800 MB was too small for a proof of 11 GB)
    return h+130+42*t,h+130+22*t,h
todo={}; mt={}; done=0
def load():
    global done
    for q in QS:
        p=f'{V}/q/{q}'
        if not os.path.exists(p) or mt.get(q)==os.stat(p).st_mtime_ns: continue
        mt[q]=os.stat(p).st_mtime_ns; res=set(os.listdir(p+'.res')) if os.path.isdir(p+'.res') else set()
        for l in open(p):
            f=l.rstrip('\n').split('\t')
            if f[0] not in res and (q,f[0]) not in seen: seen.add((q,f[0])); todo.setdefault(q,[]).append((need(q,f),f[0]))
seen=set(); run={}; slots=set(range(CPU)); last=0; bad=False
CG='/sys/fs/cgroup'+open('/proc/self/cgroup').read().strip().split('::')[1]+'/memory.stat'; FLOOR=14500      # MB of the host that stay free when a new item starts
real=lambda:sum(int(l.split()[1]) for l in open(CG) if l.split()[0] in('anon','shmem'))>>20
avail=lambda:next(int(l.split()[1]) for l in open('/proc/meminfo') if l.startswith('MemAvailable'))>>10
def pick():
    for q in (q for q in QS if todo.get(q)):
        use=sum(m[0] if time.time()-t<20 else m[1] for _,m,_,_,t in run.values()); lim=min(MEM,use+avail()-max(0,use-real())-FLOOR); j=next((j for j,(m,_) in enumerate(todo[q]) if use+m[0]<=lim),None)
        if j is not None: return q,todo[q].pop(j)
while True:
    load()
    while not bad and len(run)<CPU//2:
        x=pick()
        if not x: break
        q,(m,k)=x; s=min(slots); slots.remove(s)
        run[sp.Popen(['python3','-B',V+'/tools/check.py',f'{V}/q/{q}',f'S{s}',os.environ['CPUS'],k,str(m[2])],stdout=sp.PIPE,stderr=sp.STDOUT,text=True)]=(q,m,k,s,time.time())
    time.sleep(.02 if run else 2)
    for p in list(run):
        if p.poll() is not None:
            q,m,k,s,_=run.pop(p); slots.add(s); done+=1; o=p.stdout.read()
            if p.returncode==4 and m[2]<6500:
                h=4000 if m[2]<4000 else 6500; todo[q].insert(0,((m[0]-m[2]+h,m[1]-m[2]+h,h),k)); print('HEAP too small, again with',h,q,k,flush=True); continue
            if p.returncode: bad=True; print('NOT ACCEPTED',q,k,p.returncode,o[-600:],flush=True)
    if time.time()-last>60:
        last=time.time(); print(time.strftime('%T'),'done',done,'running',len(run),'free MB',avail(),'planned MB',sum(x[1][0] if time.time()-x[4]<20 else x[1][1] for x in run.values()),'left',{q:len(v) for q,v in todo.items()},flush=True)
    if not run and (bad or (os.path.exists(V+'/q/COMPLETE') and not any(todo.values()))): break
print(time.strftime('%T'),'STOPPED AFTER A REFUSAL' if bad else 'ALL DONE',done,flush=True); sys.exit(2 if bad else 0)
