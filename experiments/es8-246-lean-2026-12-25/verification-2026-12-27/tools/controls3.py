"""controls3.py: one more control, asked for by the skeptic: large satisfiable texts, in the call form of the scheduler, with the final check.py. From the printed text of an L13 cube and of the largest middle window
keep only the clauses with a positive literal ("all variables true" satisfies them) and use the true proof of the full text. Both checkers must refuse. Then the full text as counterpart: accepted."""
import os,sys,subprocess as sp,hashlib
V='/home/jay/research/data/verify246-20261227'; C=V+'/ctl_final3'+(sys.argv[1] if len(sys.argv)>1 else ''); os.makedirs(C); res=[]
def item(q,fam): return min((l.rstrip('\n').split('\t') for l in open(f'{V}/q/{q}') if l.split('\t')[1]==fam),key=lambda l:int(l[7]) if l[7].isdigit() else os.path.getsize(l[5]))
for q,fam in (('l13cube','l13cube'),('mid','mid')):
    l=item(q,fam); txt,hc,prf,hl=l[3:7]; x=f'{C}/{fam}-sat.cnf'; n=t=0; body=[]
    for i,c in enumerate(open(txt,'rb')):
        if i==0: h=c.split(); continue
        t+=1; w=c.split()[:-1]
        if any(not y.startswith(b'-') for y in w): body.append(c); n+=1
    open(x,'wb').write(b'p cnf '+h[2]+b' %d\n'%n+b''.join(body)); sx=hashlib.sha256(open(x,'rb').read()).hexdigest()
    for name,tx,s,want in ((fam+'-sat',x,sx,False),(fam+'-true',txt,hc,True)):
        f=f'{C}/{name}'; open(f,'w').write('\t'.join(['k','ctl',name,tx,s,prf,hl,'1000'])+'\n'); r=sp.run([sys.executable,'-B',V+'/tools/check.py',f,'S0','0-7','k','4000'],capture_output=True,text=True)
        got=(os.path.exists(f+'.res/k'),os.path.exists(f+'.STOP'),r.returncode); ok=got==((True,False,0) if want else (False,True,2)); res.append(ok); d=open(f+('.res/k' if got[0] else '.refused.k')).read().split('\t')
        print('OK ' if ok else 'WRONG',name,os.path.getsize(tx),'bytes, clauses',(n if not want else t),'of',t,'expected',want,'got',got,'|',d[6][:80],'|',d[7][:80],flush=True)
print('CONTROLS3',sum(res),'of',len(res)); sys.exit(not all(res))
