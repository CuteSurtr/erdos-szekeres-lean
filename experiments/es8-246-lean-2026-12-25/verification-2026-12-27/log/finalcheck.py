"""finalcheck.py: own count of the library and project replay from the raw tables. Every module once, the file on disk now has the recorded SHA-256 (only modules whose table is complete), numbers add up."""
import hashlib,os,re,sys,time,concurrent.futures as cf
V='/home/jay/research/data/verify246-20261227'; LP=re.search(r'LEAN_PATH=(\S+)',open(V+'/env.sh').read())[1].split(':')+['/home/jay/.elan/toolchains/leanprover--lean4---v4.24.0/lib/lean']
def ol(m): return [p for p in (f"{d}/{m.replace('.','/')}.olean" for d in LP) if os.path.exists(p)]
def sha(p):
    h=hashlib.sha256()
    with open(p,'rb') as f:
        while b:=f.read(1<<22): h.update(b)
    return h.hexdigest()
allok=True; T0=time.mktime(time.strptime('2026-12-27 12:41','%Y-%m-%d %H:%M')); total=0     # the replay with the present program began after 12:41
for part in sys.argv[1:] or ['project','lib']:
    L=open(f'{V}/mods.{part}').read().split(); R=[l.rstrip('\n').split('\t') for l in open(f'{V}/mods.{part}.tsv')]; T={}
    for r in R: T.setdefault(r[0],[]).append(r)
    miss=[m for m in L if m not in T]; extra=[m for m in T if m not in L]; dup=[m for m in T if len(T[m])>1]; tot=[0]*4; badline=[]
    for m,rs in T.items():
        q=re.fullmatch(r'REPLAYED (\S+) constants (\d+) replayed (\d+) skipped_unsafe_or_partial (\d+) opaque (\d+)(.*)',rs[-1][4])
        if not q or q[1]!=m or int(q[2])!=int(q[3])+int(q[4]): badline.append((m,rs[-1][4])); continue
        for i in range(4): tot[i]+=int(q[i+2])
    several=[m for m in L if len(ol(m))!=1]
    with cf.ThreadPoolExecutor(4) as ex: H=dict(zip(T,ex.map(lambda m:sha(ol(m)[0]),T)))
    wrong=[m for m in T if any(r[1]!=H[m] for r in T[m])]
    parts=[q for m in L for q in (ol(m)[0],ol(m)[0]+'.server',ol(m)[0]+'.private') if os.path.exists(q)]; late=[q for q in parts if max(os.stat(q).st_ctime,os.stat(q).st_mtime)>T0]; total+=tot[0]
    print(part,'stored files (.olean, .server, .private)',len(parts),'changed after 12:41',len(late),late[:3])
    ok=not(miss or extra or badline or wrong or late); allok&=ok
    print(part,'modules',len(L),'different',len(set(L)),'recorded',len(T),'missing',len(miss),'extra',len(extra),'recorded twice',len(dup),'bad lines',len(badline),badline[:3],'olean changed',len(wrong),'not exactly one olean on the path',len(several),several[:3],'| constants',tot[0],'replayed',tot[1],'not replayed',tot[2],'opaque',tot[3],'->','OK' if ok else 'NOT OK')
if len(sys.argv)==1:
    n=int(re.search(r'SCAN modules 5315 constants (\d+)',open(V+'/log/twice.out').read())[1]); print('constants in both tables',total,'by the separate scan',n); allok&=total==n
print('FINALCHECK','OK' if allok else 'NOT OK')
