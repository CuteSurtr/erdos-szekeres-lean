"""controls2.py, the controls again with the final check.py, in a new folder (nothing is deleted): check.py must accept the true item and refuse every broken one (each in its own queue, so that STOP files do not meet)"""
import sys,os,subprocess as sp,hashlib,shutil
V='/home/jay/research/data/verify246-20261227'; C=V+'/ctl_final'; os.makedirs(C); sys.path.insert(0,V+'/tools')
P={l.split('\t')[1]:l.rstrip('\n').split('\t') for l in open(V+'/proofs.tsv')}; sha=lambda p:hashlib.sha256(open(p,'rb').read()).hexdigest(); res=[]
def case(name,txt,hc,prf,hl,want):
    q=f'{C}/{name}'; open(q,'w').write('\t'.join(['k','ctl',name,txt,hc,prf,hl,'1000'])+'\n'); r=sp.run([sys.executable,'-B',V+'/tools/check.py',q,'L','24-27'],capture_output=True,text=True,timeout=250)
    acc=os.path.exists(q+'.res/k'); stop=os.path.exists(q+'.STOP'); d=open(q+('.res/k' if acc else '.refused.k')).read().split('\t'); ok=(acc,stop,r.returncode)==((True,False,0) if want else (False,True,2)); res.append(ok)
    print('OK ' if ok else 'WRONG',name,'expected',want,'got',d[3],'|',d[6][:60],'|',d[7][:60],r.stderr[-200:],flush=True)
def case5(name,txt,hc,prf,hl,want,heap='1000'):      # the call form of sched.py: queue, slot, cpus, key, heap. want: True, False or 'HEAP' (no verdict: exit 4, no result, no STOP, a line in heap.log)
    q=f'{C}/s-{name}'; open(q,'w').write('\t'.join(['other','ctl','other',txt,'0'*64,prf,'0'*64,'1000'])+'\n'+'\t'.join(['k','ctl',name,txt,hc,prf,hl,'1000'])+'\n')
    r=sp.run([sys.executable,'-B',V+'/tools/check.py',q,'S0','0-7','k',heap],capture_output=True,text=True,timeout=250); got=(os.path.exists(q+'.res/k'),os.path.exists(q+'.STOP'),r.returncode,os.path.exists(q+'.heap.log'),os.path.exists(q+'.res/other'))
    ok=got=={True:(True,False,0,False,False),False:(False,True,2,False,False),'HEAP':(False,False,4,True,False)}[want]; res.append(ok)
    print('OK ' if ok else 'WRONG','scheduler form',name,'expected',want,'got (result, STOP, exit, heap.log, other item touched)',got,r.stdout.strip()[-80:],r.stderr[-200:],flush=True)
import gzip
def pack(kind,b,x): y=f'{C}/{x}.lrat.{kind}'; open(y,'wb').write(gzip.compress(b) if kind=='gz' else sp.run(['zstd','-q','-c'],input=b,stdout=sp.PIPE).stdout); return y,hashlib.sha256(b).hexdigest()
G=[p for p in P.values() if p[4].endswith('.gz') and p[0]=='N857 row']; g=min(G,key=lambda p:abs(int(p[5])-600000)); gt=next(l.split('\t')[3] for l in open(V+'/q/rows') if l.split('\t')[4]==g[2]); gr=gzip.open(g[4]).read(); gl=gr.split(b'\n')
big=max((l.split('\t') for l in open(V+'/q/rows') if l.split('\t')[1]=='l13row'),key=lambda l:os.path.getsize(l[3]))
case5('gz-true',gt,g[2],g[4],g[3],True); case5('gz-half',gt,g[2],*pack('gz',b'\n'.join(gl[:len(gl)//2])+b'\n','gz-half'),False); case5('gz-empty',gt,g[2],*pack('gz',b'','gz-empty'),False)
case5('zst-true',gt,g[2],*pack('zst',gr,'zst-true'),True); case5('zst-half',gt,g[2],*pack('zst',b'\n'.join(gl[:len(gl)//2])+b'\n','zst-half'),False)
x=f'{C}/cut-container.lrat.gz'; b=open(g[4],'rb').read(); open(x,'wb').write(b[:len(b)//2]); case5('gz-container-cut',gt,g[2],x,g[3],False)
case5('gz-wronghash-proof',gt,g[2],g[4],'0'*64,False)
x=f'{C}/text-cut.cnf'; b=open(gt,'rb').read(); open(x,'wb').write(b[:len(b)//2]); case5('text-cut',x,g[2],g[4],g[3],False); x=f'{C}/text-empty.cnf'; open(x,'wb').close(); case5('text-empty',x,g[2],g[4],g[3],False)
x=f'{C}/text-cut-lines.cnf'; tl=b.split(b'\n'); h=tl[0].split(); body=[l for l in tl[1:] if l]; keep=body[:len(body)//2]; open(x,'wb').write(b'p cnf '+h[2]+b' %d\n'%len(keep)+b'\n'.join(keep)+b'\n'); case5('text-half-of-clauses',x,sha(x),g[4],g[3],False)
case5('heap-too-small',big[3],big[4],big[5],big[6],'HEAP','150')
for n in ('label_k5_m22','L28'):
    t=f'{V}/texts/small/{n}.cnf'; p,hl=P[n][4],P[n][3]; hc=P[n][2]; raw=sp.run(['zstd','-dcq',p],stdout=sp.PIPE).stdout if p.endswith('.zst') else open(p,'rb').read(); L=raw.split(b'\n')
    case(n+'-true',t,hc,p,hl,True)
    def f(tag,b): x=f'{C}/{n}-{tag}.lrat'; open(x,'wb').write(b); return x,hashlib.sha256(b).hexdigest()
    case(n+'-half',t,hc,*f('half',b'\n'.join(L[:len(L)//2])+b'\n'),False)
    case(n+'-empty',t,hc,*f('empty',b''),False)
    case(n+'-wronghash-proof',t,hc,p,'0'*64,False); case(n+'-wronghash-text',t,'0'*64,p,hl,False)
    k=next(i for i,l in enumerate(L) if len(l.split())>6 and b' d ' not in l); w=L[k].split(); z=w.index(b'0'); w[z+1]=str(1+(int(w[z+1])%7)).encode(); case(n+'-wronghint',t,hc,*f('wronghint',b'\n'.join(L[:k]+[b' '.join(w)]+L[k+1:])),False)
    a=open(t).read().split('\n'); h=a[0].split(); body=[x for x in a[1:] if x]
    sat=[x for x in body if any(int(y)>0 for y in x.split())]   # every clause has a positive literal: satisfiable by "all true"
    s=f'{C}/{n}-sat.cnf'; open(s,'w').write(f'p cnf {h[2]} {len(sat)}\n'+'\n'.join(sat)+'\n'); print('  satisfiable text:',len(sat),'of',len(body),'clauses'); case(n+'-satisfiable',s,sha(s),p,hl,False)
o='ll'; case('foreign-proof',f'{V}/texts/small/l4m2.cnf',P['l4m2'][2],P['ml'][4],P['ml'][3],False)
print('CONTROLS',sum(res),'of',len(res)); sys.exit(sum(res)!=len(res))
