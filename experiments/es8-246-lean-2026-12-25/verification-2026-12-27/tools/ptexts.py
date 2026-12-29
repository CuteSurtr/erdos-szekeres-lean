"""ptexts.py JOB: print texts with the printers of the fresh build into texts/, hash the printed bytes, one line per text in printed/JOB.tsv: family, index in the list of the theorem, SHA-256, bytes, file.
JOB: small | mid:K/N | five:K/N | l13row:K/N | l13cube:K/N | n66cube:K/N | n66tmpl:K/N | n66core:K/N"""
import sys,os,subprocess as sp,hashlib,json
V='/home/jay/research/data/verify246-20261227'; B=V+'/native/bin/'; D='/home/jay/research/data/'; os.makedirs(V+'/printed',exist_ok=True)
job=sys.argv[1]; fam,_,kn=job.partition(':'); k,n=map(int,kn.split('/')) if kn else (0,1); out=V+'/printed/'+job.replace(':','_').replace('/','of')+'.tsv'; O=open(out+'.part','w'); cnt=0
def rec(i,h,b,f):
    global cnt; cnt+=1; print(fam,i,h,b,f,sep='\t',file=O,flush=True)
def copy(src,name,size=None):
    f=f'{V}/texts/{fam}/{name}.cnf'; os.makedirs(os.path.dirname(f),exist_ok=True); h=hashlib.sha256(); b=0
    with open(f,'wb') as o:
        while size is None or b<size:
            t=src.read(1<<20 if size is None else min(1<<20,size-b))
            if not t: break
            o.write(t); h.update(t); b+=len(t)
    assert b>0 and (size is None or b==size),(name,b,size); rec(name,h.hexdigest(),b,f)
def frames(p,names):
    for w in names:
        a=p.stdout.readline().split(); assert a[0] in(b'T',b'ROW') and a[1].decode()==w,(a,w); copy(p.stdout,w,int(a[2]))
    assert p.stdout.read(1)==b'' and p.wait()==0
def one(cmd,name):
    p=sp.Popen(cmd,stdout=sp.PIPE,stderr=sp.DEVNULL); copy(p.stdout,name); assert p.wait()==0,name
L=lambda l:l[k::n]
if fam=='small':
    d=V+'/texts/small'
    for f in sorted(os.listdir(d)):
        if f.endswith('.cnf'): t=open(d+'/'+f,'rb').read(); rec(f[:-4],hashlib.sha256(t).hexdigest(),len(t),d+'/'+f)
elif fam=='mid':
    Q=L(open(V+'/texts/small/midlist.txt').read().splitlines()); p=sp.Popen([B+'pmid','mid'],stdin=sp.PIPE,stdout=sp.PIPE)
    p.stdin.write(('\n'.join(Q)+'\n').encode()); p.stdin.close(); frames(p,[q.split()[0] for q in Q])
elif fam=='five':
    Q=L(sp.run([B+'pmid','fivelist'],stdout=sp.PIPE,check=True,text=True).stdout.split()); frames(sp.Popen([B+'pmid','five']+Q,stdout=sp.PIPE),Q)
elif fam=='l13row':
    lo,hi=4035*k//n,4035*(k+1)//n; frames(sp.Popen([B+'n857print','13','rows',str(lo),str(hi)],stdout=sp.PIPE,bufsize=1<<20),[str(i) for i in range(lo,hi)])
elif fam=='l13cube':
    ids=[r.split('\t')[1] for r in open(V+'/clone/experiments/l13-formal-2026-12-17/evidence/cubes.tsv')][1:]; assert len(ids)==416
    for i in L(range(416)): one([B+'n857print','13','cube',str(i),D+f'campaign-20261217/workers/es-formal/descriptors/{ids[i]}.bin'],str(i))
elif fam=='n66cube':
    for i in L(range(105)): one([B+'n66cube','trim',str(i),D+f'formalize-20261122/n66-level15/desc/{i}.txt'],str(i))
elif fam=='n66tmpl':
    for i in L(range(421)): one([B+'n66row','st','208',D+'formalize-20261122/n66-rowsvalid/data/trim208.idx'] if i==208 else [B+'n66row','t',str(i)],str(i))
elif fam=='n66core':
    for i in L(range(208)): one([B+'n66row','c',str(i)],str(i))
else: raise SystemExit('job')
O.close(); os.rename(out+'.part',out); print(job,cnt,'DONE')
