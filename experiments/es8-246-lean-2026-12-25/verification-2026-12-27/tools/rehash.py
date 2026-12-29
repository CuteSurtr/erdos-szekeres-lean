"""rehash.py: after the last proof check: hash every printed text again (4 threads) and compare with coverage.tsv; test that no text and no proof file was written after the check of its item had started."""
import concurrent.futures as cf,glob,hashlib,os,sys,time
V='/home/jay/research/data/verify246-20261227'; H={}
def h(f):
    x=hashlib.sha256()
    with open(f,'rb') as o:
        while b:=o.read(1<<22): x.update(b)
    return x.hexdigest()
fs=sorted(glob.glob(V+'/texts/*/*.cnf')); want={}
for p in glob.glob(V+'/printed/*.tsv'):
    for l in open(p): a=l.rstrip('\n').split('\t'); want[a[4]]=a[2]
cov=open(V+'/coverage.tsv').read(); t0=time.time()
with cf.ThreadPoolExecutor(4) as ex: got=dict(zip(fs,ex.map(h,fs)))
bad=[f for f in fs if got[f]!=want.get(f)]; notcov=[f for f in fs if got[f] not in cov]
late=n=0
for q in glob.glob(V+'/q/*'):
    if not os.path.isfile(q) or not os.path.isdir(q+'.res'): continue
    for l in open(q):
        a=l.rstrip('\n').split('\t'); r=f'{q}.res/{a[0]}'
        if not os.path.exists(r): continue
        d=open(r).read().rstrip('\n').split('\t'); n+=1; start=time.mktime(time.strptime(d[12],'%Y-%m-%d %H:%M:%S'))-float(d[9])
        if max(os.stat(a[3]).st_mtime,os.stat(a[5]).st_mtime)>start: late+=1; print('LATE',r)
print('texts',len(fs),'printed table',len(want),'hash differs',len(bad),'not in coverage',len(notcov),'| results',n,'text or proof written after the start',late,'| seconds',round(time.time()-t0)); print('REHASH OK' if len(fs)==5917==len(want) and not bad and not notcov and not late and n==5910 else 'REHASH NOT OK',bad[:5]); 
