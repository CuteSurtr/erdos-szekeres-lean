"""k2.py FILE ROOT WORK MEM CPUS: type check every declaration of FILE with the kernel of Lean 4.33.1 (b33/check), in parts, and join the results.
A part that needs more than CAP MB is stopped; the declaration it was working on goes to the list `heavy`, which runs afterwards one at a time; its unfinished rest runs again. When the machine has less
than FLOOR MB available, the youngest part is stopped and repeated. The end: every declaration number occurs in the results, none refused, each part printed ACCEPTED or was stopped by this program.
WORK keeps all outputs, so a new start goes on where the last one ended."""
import os,random,re,subprocess as sp,sys,time
F,ROOT,W,MEM,CPUS=sys.argv[1],sys.argv[2],sys.argv[3],int(sys.argv[4]),sys.argv[5]; CAP=int(os.environ.get('CAP','4500')); FLOOR=13500; os.makedirs(W,exist_ok=True); here=os.path.dirname(os.path.abspath(__file__))
N=sum(l[:1]=="D" for l in open(F)); print("declarations",N,flush=True)

def res():                                                     # number -> file, and refusals
    d={}; r=[]
    for f in sorted(os.listdir(W)):
        if f.endswith('.out'):
            for l in open(f'{W}/{f}'):
                if l.startswith('REFUSED'): r.append(l.strip())
                elif l.endswith('\n') and l.split(' ')[0].isdigit(): d[int(l.split(' ')[0])]=f
    return d,r
hf=W+'/heavy.txt'; heavy=[int(x) for x in open(hf).read().split()] if os.path.exists(hf) else []
avail=lambda:int(re.search(r'MemAvailable:\s+(\d+)',open('/proc/meminfo').read())[1])//1024
def anon(p):
    try: return int(re.search(r'RssAnon:\s+(\d+)',open(f'/proc/{p}/status').read())[1])//1024
    except Exception: return 0
k=max([int(f.split('.')[0]) for f in os.listdir(W) if f.endswith('.plan')],default=0); log=open(W+'/k2.log','a')
def start(plan,cap):
    global k; k+=1; b=f'{W}/{k}'; open(b+'.plan','w').write('\n'.join(map(str,sorted(plan)))+'\n')
    p=sp.Popen(['bash','-c','ulimit -s unlimited; exec "$@"','x',here+'/b33/check',F,ROOT,b+'.plan',b+'.out'],stdout=open(b+'.log','w'),stderr=sp.STDOUT); return dict(p=p,k=k,plan=sorted(plan),cap=cap,peak=0,t=time.time())
def say(*a): s=time.strftime('%T ')+' '.join(map(str,a)); print(s,flush=True); log.write(s+'\n'); log.flush()
def finish(r,why):
    d={int(l.split(' ')[0]) for l in open(f"{W}/{r['k']}.out") if l.endswith('\n') and l.split(' ')[0].isdigit()} if os.path.exists(f"{W}/{r['k']}.out") else set()
    rest=[x for x in r['plan'] if x not in d]; last=open(f"{W}/{r['k']}.log").read().strip().splitlines()[-1:]; say('part',r['k'],why,f"{len(r['plan'])-len(rest)}/{len(r['plan'])}",f"{time.time()-r['t']:.0f} s peak {r['peak']} MB",*[x[:300] for x in last]); return rest
def go(parts,J,cap):
    run=[]; bad=False
    while parts or run:
        while parts and len(run)<J and (len(run)+1)*cap<=MEM and (avail()>FLOOR+cap or not run) and not (run and time.time()-run[-1]['t']<2): run.append(start(parts.pop(0),cap))
        time.sleep(1); low=avail()<FLOOR
        for r in list(run):
            a=anon(r['p'].pid); r['peak']=max(r['peak'],a)
            if r['p'].poll() is not None:
                run.remove(r); rest=finish(r,f"exit {r['p'].returncode}")
                if r['p'].returncode or rest: bad=True                      # refused or broken: shown at the end, never repeated silently
            elif a>r['cap'] and r['cap']<MEM:
                r['p'].kill(); r['p'].wait(); run.remove(r); rest=finish(r,'over the cap')
                if rest: heavy.append(rest[0]); open(hf,'a').write(f'{rest[0]}\n'); rest=rest[1:]
                if rest: parts.append(rest)
        if low and len(run)>1: r=run.pop(); r['p'].kill(); r['p'].wait(); rest=finish(r,'machine low on memory'); parts.append(rest); time.sleep(5)
    return bad
d,ref=res(); todo=[x for x in range(N) if x not in d and x not in heavy]; random.Random(7).shuffle(todo); P=max(1,min(36,len(todo)//50)); say('to do',len(todo),'heavy',len(heavy),'done',len(d))
assert MEM>=CAP; bad=go([todo[i::P] for i in range(P)] if todo else [],MEM//CAP,CAP)
d,_=res(); hv=[x for x in dict.fromkeys(heavy) if x not in d]; say('heavy ones',hv); bad=go([hv] if hv else [],1,MEM) or bad
d,ref=res(); miss=[x for x in range(N) if x not in d]
# controls: three changed copies of the small file must not be accepted
c=[]
S=here+'/t_TwoCase.Frame.txt'; L=open(S).read().split('\n'); D=[i for i,l in enumerate(L) if l.startswith('DT')]; nd=[i for i,l in enumerate(L) if l[:1]=='D']
open(W+'/ctl.plan','w').write('\n'.join(map(str,range(len(nd))))+'\n')
def ctl(name,M,want):
    open(f'{W}/ctl.{name}.txt','w').write('\n'.join(M)); q=sp.run([here+'/b33/check',f'{W}/ctl.{name}.txt','Nat.exists_infinite_primes',W+'/ctl.plan',f'{W}/ctl.{name}.res'],capture_output=True,text=True); ok=(q.returncode==0 and '\nACCEPTED ' in q.stdout)==want; c.append(ok); say('control',name,'as expected' if ok else 'WRONG',(q.stdout+q.stderr).strip().splitlines()[-1][:160])
ctl('true',L,True); a,b=D[len(D)//2],D[len(D)//3]
M=L[:]; x=M[a].split(' '); x[-1]=L[b].split(' ')[-1]; M[a]=' '.join(x); ctl('foreign_proof',M,False)
M=L[:]; x=M[a].split(' '); x[-2]=L[b].split(' ')[-2]; M[a]=' '.join(x); ctl('foreign_statement',M,False)
M=L[:]; M.pop(a-1); ctl('missing_line',M,False)
M=L[:]; M=M[:-3]; ctl('cut_end',M,False)
ok=not miss and not ref and not bad and all(c); say(('KERNEL2 OK' if ok else 'KERNEL2 NOT OK'),'checked',len(d),'of',N,'refused',len(ref),'missing',len(miss),'controls',sum(c),'of',len(c)); [say(x[:400]) for x in ref[:20]]; sys.exit(not ok)
