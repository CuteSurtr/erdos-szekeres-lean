#!/usr/bin/env python3
"""Half-turn queue: HT_WORKERS workers, memory gate, resumable (a case with a receipt is skipped). Stop gently: touch STOP. Status: status.json."""
import json,os,subprocess,sys,threading,time,fcntl
W='<work>'; WORKERS=int(os.environ.get('HT_WORKERS','6')); BUDGET=float(os.environ.get('HT_MEM_GB','34')); LIMIT=int(os.environ.get('HT_LIMIT','14400'))
assert WORKERS<=14
lk=open(W+'/queue.lock','w'); fcntl.flock(lk,fcntl.LOCK_EX|fcntl.LOCK_NB); os.nice(10)
plan=json.load(open(W+'/plan.json'))['cases']
done={f[:-5] for f in os.listdir(W+'/receipts') if f.endswith('.json')}
fail=set()
if os.path.exists(W+'/failures.jsonl'): fail={json.loads(l)['name'] for l in open(W+'/failures.jsonl') if l.strip()}
todo=[c for c in plan if c['name'] not in done and c['name'] not in fail]; idx=0; L=threading.Lock(); cond=threading.Condition(); used=0.0; t0=time.time(); fin=[]; active={}
def log(m):
    with open(W+'/queue.log','a') as f: f.write(time.strftime('%F %T ')+m+'\n')
class Gate:
    def __init__(s,gb): s.gb=min(gb,BUDGET)
    def __enter__(s):
        global used
        with cond:
            while used+s.gb>BUDGET: cond.wait()
            used+=s.gb
    def __exit__(s,*a):
        global used
        with cond: used-=s.gb; cond.notify_all()
def step(n,what,gb):
    with Gate(gb):
        active[n]=what
        p=subprocess.run([sys.executable,'-B',W+'/ht_steps.py',what,n,str(LIMIT)],capture_output=True,text=True)
    if p.returncode: raise RuntimeError(f'{what}: rc {p.returncode} {(p.stdout+p.stderr)[-600:]}')
def status(state='running'):
    el=time.time()-t0; left=len(todo)-len(fin); est=sum(c['est'] for c in todo if c['name'] not in fin)
    de=sum(c['est'] for c in todo if c['name'] in fin); rate=de/el if el and de else None
    json.dump(dict(state=state,updated=time.strftime('%F %T'),pid=os.getpid(),planned=len(plan),receipts=len([f for f in os.listdir(W+'/receipts') if f.endswith('.json')]),this_run_done=len(fin),failed=len(fail),left=left,active=dict(active),mem_used=round(used,1),eta_hours=round(est/rate/3600,1) if rate else None),open(W+'/status.json.tmp','w'),indent=1); os.replace(W+'/status.json.tmp',W+'/status.json')
def worker(k):
    global idx
    while True:
        if os.path.exists(W+'/STOP'): return
        with L:
            if idx>=len(todo): return
            c=todo[idx]; idx+=1
        n=c['name']; t=time.time()
        try:
            rd=f'{W}/run/{n}'
            step(n,'solve',5.2); raw=json.load(open(rd+'/state.json'))['raw_bytes']/1e9
            step(n,'trim',max(2.0,1.5*raw+0.8)); step(n,'finish',2.6)
            with L: fin.append(n); log(f'done {n} {time.time()-t:.0f}s')
        except Exception as e:
            with L:
                fail.add(n); log(f'FAILED {n} {e}')
                with open(W+'/failures.jsonl','a') as f: f.write(json.dumps(dict(name=n,error=str(e),time=time.strftime('%F %T')))+'\n')
        active.pop(n,None)
        with L: status()
log(f'start: {len(todo)} to do, {WORKERS} workers, {BUDGET} GB'); status()
th=[threading.Thread(target=worker,args=(i,)) for i in range(WORKERS)]
for t in th: t.start(); time.sleep(2)
for t in th: t.join()
status('stopped' if os.path.exists(W+'/STOP') else 'finished'); log('queue ended')
