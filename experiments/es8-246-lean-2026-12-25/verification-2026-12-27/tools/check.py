"""check.py QUEUE LANE CPUS: works off a queue file (lines: key, family, id, text file, SHA-256 of text, proof file, SHA-256 of proof, heap MB; tab) together with other lanes.
For each item: (1) hash the text file that both checkers read; (2) send the unpacked proof through one pass to three readers: SHA-256, cake_lpr (named pipe), lrats (stdin);
(3) accept only if both hashes equal the queue (= the public tables), cake_lpr writes exactly `s VERIFIED UNSAT` and lrats writes its line `s VERIFIED UNSAT (LratS, ...` for this text.
The first refusal writes STOP and halts all lanes. A run in which lrats saw fewer proof bytes than were sent is repeated once; both runs are recorded."""
import sys,os,subprocess as sp,hashlib,threading,time,fcntl
V='/home/jay/research/data/verify246-20261227'; Q,lane,cpus=sys.argv[1:4]; R=Q+'.res'; STOP=Q+'.STOP'; os.makedirs(R,exist_ok=True); os.makedirs(Q+'.claim',exist_ok=True); T=f'{Q}.tmp/{lane}'; os.makedirs(T,exist_ok=True)
CAKE='/home/jay/.local/bin/cake_lpr'; LR=V+'/native/bin/lrats'
sha=lambda p:hashlib.file_digest(open(p,'rb'),'sha256').hexdigest()
assert sha(CAKE)=='c14ff49853e890436d6a2fbf66a85b9492dad1dcd2d76254f16a89f2236c8a54'; LS=sha(LR); PIN=['taskset','-c',cpus]
def run(txt,hc,prf,hl,heap):
    t0=time.time(); gc=sha(txt); ff=T+'/p.lrat'
    if os.path.exists(ff): os.remove(ff)
    os.mkfifo(ff); src=sp.Popen(PIN+['zstd','-dcq',prf] if prf.endswith(('.zst','.gz')) else PIN+['cat',prf],stdout=sp.PIPE)
    c=sp.Popen(PIN+[CAKE,f'--CML_HEAP_SIZE={heap}',txt,ff],stdout=sp.PIPE,stderr=sp.STDOUT); l=sp.Popen(PIN+['/usr/bin/time','-f','T %U %M','-o',T+'/lt',LR,txt],stdin=sp.PIPE,stdout=sp.PIPE,stderr=sp.STDOUT,bufsize=0)
    import queue; qs=[queue.Queue(4),queue.Queue(4)]; sent=[0,0]; err=['','']; o=[b'',b'']
    def opn(i):   # open the pipe without waiting for ever if cake_lpr has already ended
        if i==1: return l.stdin
        while True:
            try: fd=os.open(ff,os.O_WRONLY|os.O_NONBLOCK); os.set_blocking(fd,True); return os.fdopen(fd,'wb',0)
            except OSError:
                if c.poll() is not None: raise BrokenPipeError('cake_lpr ended before it opened the proof')
                time.sleep(.01)
    def feed(i):
        end=False
        try:
            f=opn(i)
            while True:
                b=qs[i].get()
                if not b: end=True; break
                m=memoryview(b)
                while m: k=f.write(m); sent[i]+=k; m=m[k:]
            f.close()
        except Exception as e:
            err[i]=repr(e)[:80]
            while not end: end=not qs[i].get()     # keep the other reader supplied
    def rd(i,p): o[i]=p.stdout.read()
    th=[threading.Thread(target=feed,args=(i,)) for i in (0,1)]+[threading.Thread(target=rd,args=(0,c)),threading.Thread(target=rd,args=(1,l))]; [x.start() for x in th]
    h=hashlib.sha256(); n=0
    while b:=src.stdout.read(1<<21): h.update(b); n+=len(b); [q.put(b) for q in qs]
    [q.put(b'') for q in qs]; [x.join() for x in th]; rc=(src.wait(),c.wait(),l.wait()); os.remove(ff); gl=h.hexdigest()
    ot=o[0].decode(errors='replace'); ol=o[1].decode(errors='replace'); okc=ot=='s VERIFIED UNSAT\n'; okl=ol.startswith('s VERIFIED UNSAT (LratS, ') and ol.count('\n')==1 and f' {txt} bytes {os.path.getsize(txt)} steps ' in ol
    try: tl=open(T+'/lt').read().split('\n')[-2].split()[1:]
    except Exception: tl=['?','?']
    v='ACCEPTED' if gc==hc and gl==hl and okc and okl and rc[0]==0 else 'HASH' if gc!=hc or gl!=hl else 'REFUSED'
    return v,dict(text=gc==hc,proof=gl==hl,cake=ot.strip()[:90],lrats=(ol.strip()[:16]+' steps '+ol.strip().rsplit(' ',1)[-1]) if okl else ol.strip()[:90],bytes=n,sent=sent,err=err,rc=rc,sec=round(time.time()-t0,1),lrats_s_kB=tl)
if __name__=='__main__':
    for line in open(Q):
        if sys.argv[4:] and not line.startswith(sys.argv[4]+'\t'): continue      # single item, for sched.py
        key,fam,i,txt,hc,prf,hl,heap=line.rstrip('\n').split('\t'); heap=sys.argv[5] if sys.argv[5:] else heap; f=f'{R}/{key}'
        if os.path.exists(STOP): print('STOPPED'); sys.exit(3)
        if os.path.exists(f): continue
        g=open(f'{Q}.claim/{key}','w')
        try: fcntl.flock(g,fcntl.LOCK_EX|fcntl.LOCK_NB)
        except OSError: continue
        if os.path.exists(f): continue
        v,d=run(txt,hc,prf,hl,heap); hist=''
        if v=='REFUSED' and d['sent'][1]<d['bytes'] and d['cake']=='s VERIFIED UNSAT': hist='first run: '+repr(d)+' '; v,d=run(txt,hc,prf,hl,heap)
        if v=='REFUSED' and d['text'] and d['proof'] and d['cake']=='CakeML heap space exhausted.':      # no verdict: the item goes back, to be checked from the start with a larger heap
            open(f'{Q}.heap.log','a').write('\t'.join([time.strftime('%F %T'),key,fam,i,'heap MB',str(heap),repr(d)])+'\n'); print('HEAP',key,heap); sys.exit(4)
        rec='\t'.join([key,fam,i,v,hc,hl,d['cake'],d['lrats'],str(d['bytes']),str(d['sec']),' '.join(d['lrats_s_kB']),lane,time.strftime('%F %T'),hist if v=='ACCEPTED' else hist+repr(d)])
        if v!='ACCEPTED':
            open(f'{Q}.refused.{key}','w').write(rec+'\n'); open(STOP,'a').write(rec+'\n'); print('REFUSED',key); sys.exit(2)
        open(f+'.w','w').write(rec+'\n'); os.rename(f+'.w',f)
    print('LANE DONE',lane)
