"""camp.py: driver of the campaign N(8;6,6) <= 53. State is only on disk, so a restart (also after a reboot) goes on by itself:
 work/ID/done.json    = certified (cake_lpr on the unpacked proof, every clause in the frozen text, second clause check) -> never touched again
 work/ID/solved.json  = refuted by the solver, trimmed proof on disk, certification still to do
 anything else        = the leaf starts again from nothing.
Files HOLD (no new leaf), STOP (everything ends). ledger.csv: one line per finished process, CPU from wait4. heart.json: CPU of running processes, added as 'lost' after a crash.
Limits: 350 CPU-h, free disk 200 GB, 42.6 GB RAM in use on the machine, projection > 450 CPU-h after 100 h. Exit 10 of the solver = model of everything: check it, then stop everything."""
import os,sys,json,time,subprocess,signal,random,re,shutil,datetime
C=os.environ.get('CAMP','/home/jay/research/data/es8-cap53-20261228/'); F=C+'freeze/'; PY='/home/jay/research/data/six10-linux-20261105/venv.disk/bin/python'; NV=1647530
NAP=float(os.environ.get('NAP','1')); SOLVE=[0,1,2,3,4,5,6,7,8,9,10]; CERT=[11,12,13,14,15]; LEAFSEC=14400; HARD=350.0; PROJ=450.0; FREE_NEW=215; FREE_STOP=203; RAM_KILL=42600; RAM_NEW=38500; MEMS=3000; MEMC=3500
J=lambda p:json.load(open(p)); T=time.time; ts=lambda:datetime.datetime.now().strftime('%d %b %H:%M')
def put(p,o): open(p+'.tmp','w').write(json.dumps(o)); os.replace(p+'.tmp',p)
def say(s): open(C+'STATUS.md','a').write(f'- {ts()} {s}\n')
def ram(): m={l.split(':')[0]:int(l.split()[1]) for l in open('/proc/meminfo')}; return (m['MemTotal']-m['MemAvailable'])//1024
def free(): return shutil.disk_usage(C).free/2**30
def tree(pid):
    o=[pid]
    for p in o:
        try: o+=[int(x) for t in os.listdir(f'/proc/{p}/task') for x in open(f'/proc/{p}/task/{t}/children').read().split()]
        except OSError: pass
    return o
HZ=os.sysconf('SC_CLK_TCK')
def usage(pid):
    c=r=0
    for p in tree(pid):
        try: s=open(f'/proc/{p}/stat').read().rsplit(')',1)[1].split(); c+=sum(map(int,s[11:15]))/HZ; r+=int(s[21])*4//1024
        except (OSError,ValueError,IndexError): pass
    return c,r
cubes=[l.rstrip('\n').split('\t') for l in open(F+'cubes.tsv')]; P={x['id']:x['pred'] for x in J(F+'partition.json')}
SKIP=set(J(C+'have.json'))                                     # leaves certified before the campaign (pilot and symmetry cubes), re-checked in Gate 0
order=sorted(i for _,i,_ in cubes if i not in SKIP); random.Random(53).shuffle(order); D=lambda i:C+'work/'+i+'/'
class Led:
    def __init__(s):
        s.f=C+'ledger.csv'; s.cpu=sum(float(l.split(',')[3]) for l in open(s.f)) if os.path.exists(s.f) else 0.0
        if os.path.exists(C+'heart.json'):
            h=J(C+'heart.json'); x=sum(v[0] for v in h['run'].values()); s.other=h['other']
            if x: s.add('-','lost',x,0,0,0,-1)
        else: s.other=0.0
        s.last=None
    def add(s,i,st,cpu,wall,rss,rc,cp): open(s.f,'a').write(f'{int(T())},{i},{st},{cpu:.1f},{wall:.1f},{rss},{rc},{cp}\n'); s.cpu+=cpu
    def slice(s):                                               # CPU of the Lean work (slice es53): positive differences are added, so a reset loses nothing
        try: v=int(subprocess.run(['systemctl','--user','show','es53.slice','-p','CPUUsageNSec','--value'],capture_output=True,text=True).stdout)/1e9
        except ValueError: return
        if v<1e9: s.other+=(v-s.last if s.last is not None and v>=s.last else 0 if s.last is None else v); s.last=v
L=Led(); run={}                                                # cpu number -> dict(id,stage,pid,t0)
def start(cp,i,st):
    d=D(i)
    if st=='solve':
        shutil.rmtree(d,ignore_errors=True); os.makedirs(d); U=subprocess.run([F+'tool/units.sh',i],capture_output=True,text=True,check=True).stdout.split()
        open(d+'tail','w').write(''.join(u+' 0\n' for u in U)+open(F+'tail_L16.txt').read()); cmd=[F+'tool/inc3',str(NV),F+'start.cl',d+'tail',F+'pool.cl',d.rstrip('/'),str(LEAFSEC)]; out=d+'log'
    else: cmd=[F+'tool/cert53.sh',d,i]; out='/dev/null'
    pr=subprocess.Popen(['taskset','-c',str(cp),'nice','-n','10','prlimit','--core=0','timeout','-k','10',str(LEAFSEC+3600)]+cmd,stdout=open(out,'w'),stderr=subprocess.STDOUT,env={**os.environ,'FULL':F+'frozen.bin','OMP_NUM_THREADS':'1'},start_new_session=True)
    run[cp]=dict(id=i,stage=st,pid=pr.pid,t0=T(),kill=False,pr=pr)   # keep pr: a forgotten Popen object is waited for by the next Popen() and wait4 below never sees the exit
def kill(cp):
    run[cp]['kill']=True
    try: os.killpg(run[cp]['pid'],signal.SIGTERM)
    except OSError: pass
def tryn(i,st):
    p=D(i).rstrip('/')+'.tries.json'; q=J(p) if os.path.exists(p) else {}; q[st]=q.get(st,0)+1; put(p,q); return q[st]
slow=[True]                                                    # small-cache cores 8-11 may take leaves
bad={}                                                          # leaves that need a look: not started again
def finish(cp,rc,cpu,rss):
    r=run.pop(cp); r['pr'].returncode=rc; i,st=r['id'],r['stage']; L.add(i,st,cpu,T()-r['t0'],rss,rc,cp); d=D(i)
    if r['kill']: return
    if st=='solve':
        g=open(d+'log').read(); m=re.search(r'conflicts:\s+(\d+)',g)
        if rc==20: os.remove(d+'tail'); put(d+'solved.json',dict(conflicts=int(m[1]),cpu=cpu,rss=rss,slot=cp,secs=T()-r['t0'])); return
        if rc==10: model(i); return
        if rc==0: bad[i]='OPEN (time limit)'
        elif tryn(i,'solve')>=2: bad[i]=f'solver exit {rc} twice'
    elif rc==0:
        t=open(d+'cert.txt').read(); k=J(d+'chk.json'); assert k['certified'] and re.search(r'^s VERIFIED UNSAT \| trim.cnf '+k['trim_cnf_sha256'],t,re.M)
        q=re.search(r'proof.rp (\w+) (\d+) bytes',t); put(d+'done.json',dict(id=i,**J(d+'solved.json'),cert_cpu=cpu,trim_cnf_sha256=k['trim_cnf_sha256'],proof_rp_sha256=q[1],rp_bytes=int(q[2]))); return
    elif tryn(i,'cert')>=2: bad[i]='certification failed twice: '+open(d+'cert.txt').read()[-200:].replace('\n',' ')
    if i in bad:
        say(f'**{i}: {bad[i]}**'); put(C+'bad.json',bad)
        if len(bad)>=3: open(C+'HOLD','a').write('3 bad leaves\n'); say('**HOLD: three leaves need a look, no new leaf starts**')
def model(i):
    open(C+'HOLD','a').write('model\n'); d=D(i).rstrip('/'); r=subprocess.run([PY,'-B',F+'tool/satcheck.py',d],capture_output=True,text=True); open(C+'SAT_RESULT.txt','a').write(f'{ts()} leaf {i}\n{r.stdout}{r.stderr[-2000:]}\n')
    say(f'**SAT: the solver found a model of the complete text of leaf {i}. Separate checker: {r.stdout.strip()[-300:]} . EVERYTHING STOPS.**'); open(C+'STOP','a').write('model\n')
def stats():
    dn=[i for i in order if os.path.exists(D(i)+'done.json')]; k=0
    while k<len(order) and (order[k] in bad or os.path.exists(D(order[k])+'done.json')): k+=1
    pre=[i for i in order[:k] if i not in bad]; tot=sum(P[i] for i in order); o=dict(done=len(dn),of=len(order),prefix=len(pre),cpu=(L.cpu+L.other+sum(usage(r['pid'])[0] for r in run.values()))/3600)
    if len(pre)>=20:
        q=[J(D(i)+'done.json') for i in pre]; w=sum(P[i] for i in pre); c=sum(x['cpu']+x['cert_cpu'] for x in q)/3600; o.update(leafcpu=c/w*tot, disk=sum(x['rp_bytes'] for x in q)/w*tot/2**30, conflicts=sum(x['conflicts'] for x in q)/w*tot/1e9)
        over=(o['cpu']-sum(J(D(i)+'done.json')['cpu']+J(D(i)+'done.json')['cert_cpu'] for i in dn)/3600); o['projected']=o['leafcpu']+max(over,0)+L.other/3600*0   # leaves + everything spent beside finished leaves
        o['free_end']=free()-(o['disk']-sum(J(D(i)+'done.json')['rp_bytes'] for i in dn)/2**30)
    return o
def line(o): return f"[CPU {o['cpu']:.1f} of 350 h, free {free():.0f} GB, RAM {ram()/1024:.0f} GB] certified {o['done']} of {o['of']} campaign leaves (+{len(SKIP)} from before)"+(f"; projection from the first {o['prefix']} leaves of the random order: {o['projected']:.0f} CPU-h, {o['conflicts']:.2f}e9 conflicts, {o['disk']:.0f} GB, free at the end {o['free_end']:.0f} GB" if 'projected' in o else '')+(f'; to look at: {bad}' if bad else '')
def main():
    if os.path.exists(C+'STOP'): return
    say(f'driver starts, {sum(os.path.exists(D(i)+"done.json") for i in order)} of {len(order)} leaves already certified'); hour=T(); hb=0; why=None
    if os.path.exists(C+'bad.json'): bad.update(J(C+'bad.json'))
    signal.signal(signal.SIGTERM,lambda *a:(_ for _ in ()).throw(SystemExit))
    try:
        while True:
            while run:
                try: pid,s,ru=os.wait4(-1,os.WNOHANG)
                except ChildProcessError: break
                if not pid: break
                c=[k for k,r in run.items() if r['pid']==pid]
                if c: finish(c[0],os.waitstatus_to_exitcode(s),ru.ru_utime+ru.ru_stime,ru.ru_maxrss//1024)
            if os.path.exists(C+'STOP'): why=why or 'STOP file'; break
            if T()-hb>30:
                hb=T()
                for k in [k for k in run if not os.path.exists(f"/proc/{run[k]['pid']}")]: say(f"**exit of {run[k]['id']} ({run[k]['stage']}) was missed, it starts again**"); run.pop(k)
                L.slice(); u={k:usage(r['pid']) for k,r in run.items()}; put(C+'heart.json',dict(t=T(),other=L.other,run={run[k]['id']+':'+run[k]['stage']:u[k] for k in u})); cpu=(L.cpu+L.other+sum(x[0] for x in u.values()))/3600
                if cpu>=HARD: why='CPU limit of 350 h reached'; break
                if free()<FREE_STOP: why=f'free disk below {FREE_STOP} GB'; break
                if ram()>RAM_KILL and u: k=max(u,key=lambda k:u[k][1]); say(f"RAM {ram()} MB: stopped {run[k]['id']} ({u[k][1]} MB), it starts again later"); kill(k)
                if T()-hour>=3600 or not os.path.exists(C+'first'):
                    hour=T(); open(C+'first','w'); o=stats(); say(line(o)); put(C+'stats.json',o)
                    if o['cpu']>=100 and 'projected' in o and (o['projected']>PROJ or o['free_end']<200): why=f"projection {o['projected']:.0f} CPU-h, free disk at the end {o['free_end']:.0f} GB: over the limit"; open(C+'STOP','a').write(why+'\n'); break
                    if o['cpu']>=100 and 'projected' not in o and not os.path.exists(C+'HOLD'): open(C+'HOLD','a').write('no projection at 100 h\n'); say('**HOLD: 100 CPU-h used and no projection possible**')
                    if o.get('projected',0)>330 and slow[0]: slow[0]=False; say('projection above 330 CPU-h: the four small-cache cores take no new leaves (they cost about 2.5 times the CPU)')
            busy={r['id'] for r in run.values()}; hold=os.path.exists(C+'HOLD'); cert=[i for i in order if i not in busy and i not in bad and os.path.exists(D(i)+'solved.json') and not os.path.exists(D(i)+'done.json')]
            new=[i for i in order if i not in busy and i not in bad and not os.path.exists(D(i)+'solved.json')] if not hold else []
            if not cert and not new and not run: why='all leaves are done' if not hold and not bad else f'nothing left to start (HOLD {hold}, to look at {len(bad)})'; break
            for cp in CERT:
                if cp not in run and cert and ram()+MEMC<41500: start(cp,cert.pop(0),'cert'); time.sleep(.2)
            back=len(cert)                                      # refuted leaves wait on the disk with 3-5 GB each
            for cp in [c for c in SOLVE if c<8 or slow[0]]:
                if cp not in run and new and back<8 and ram()+MEMS*.6<RAM_NEW and free()>FREE_NEW: start(cp,new.pop(0),'solve'); time.sleep(NAP)
            time.sleep(2)
    finally:
        for k in list(run): kill(k)
        time.sleep(3)
        for k in list(run):
            try: os.killpg(run[k]['pid'],signal.SIGKILL)
            except OSError: pass
        t=T()
        while run and T()-t<20:
            try: pid,s,ru=os.wait4(-1,0)
            except ChildProcessError: break
            for k in [k for k,r in run.items() if r['pid']==pid]: finish(k,-9,ru.ru_utime+ru.ru_stime,ru.ru_maxrss//1024)
        L.slice(); put(C+'heart.json',dict(t=T(),other=L.other,run={})); o=stats(); put(C+'stats.json',o); say(f"driver ends: {why or 'signal'}. {line(o)}")
        if why: put(C+'end.json',dict(why=why,t=ts(),**o))
if __name__=='__main__': main()
