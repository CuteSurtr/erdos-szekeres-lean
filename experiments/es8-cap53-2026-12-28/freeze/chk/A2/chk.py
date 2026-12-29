"""chk.py DIR CUBE [16 | --level 16] [--cake] [--rows FILE] [--out FILE]: clause verifier for DIR/trim.cnf(.zst). Own code: imports neither tail.py nor pysat nor a November program.
CUBE = '25:0,12:1,...' (state:bit, 1 = used) or the id of a leaf of A3/partition.json. Every clause of trim.cnf must be
 (a) geometry : a clause F1..F8 of the generator, decided by geo.py (own definition; geo_test.py compares it with November's generator, pool_gen.py checks the pools)
 (b) unit     : a unit of a fixed state (0, 1) or of CUBE
 (c) row      : 'the states of T are not all used' where T contains a support of rows_ok.json (rows with a complete justification)
 (d) counter  : a clause of the split counter 'at most L unused states', built here from its definition; each clause is also checked against the meaning of its variables
 (e) symmetry : a clause of the lex-leader block built here from the fixed list PAIRS (the same list for every cube)
 (f) mirror   : a clause of the block 'unused states in D >= unused states in C' (P3, PROOF.md section 4b), built here from its definition, variables after the symmetry block.
                The representative chosen in the proof has this property in every leaf, so the class is allowed everywhere; a leaf may use it or not
Anything else = reject. The verdict of cake_lpr is taken from DIR/cert.txt of tool/cert.sh (must end with CERT_OK and name the sha256 of the same trim.cnf); --cake runs cake_lpr here on trim.lrat(.zst) instead.
Writes A2/chk/<name of DIR>.json (or --out). certified = every clause accepted and a cake_lpr verdict for this file."""
import sys,os,json,hashlib,itertools,subprocess,time,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import geo
A2='/home/jay/research/data/es8-cap53-20261228/freeze/chk/A2/'
S0=988541; GEO=1647026                                   # selector of state s = S0+s; last variable of the generator (pool_gen.py asserts both)
ST=sorted((f for f in itertools.product(range(5),repeat=4) if f[0]>=f[1]>=f[2]>=f[3]),key=lambda f:(sum(f),f)); assert len(ST)==70 and ST[:2]==[(0,0,0,0),(1,0,0,0)]
TAU=[ST.index(tuple(sum(x>i for x in f) for i in range(4))) for f in ST]     # conjugate diagram = colour exchange
D=[s for s in range(2,70) if ST[s][0]==4 and ST[s][3]>=1]; R=[s for s in range(2,70) if s not in D]; assert (len(D),len(R))==(20,48)
PAIRS=[(32,37),(29,25),(39,45),(24,30),(46,52),(47,50),(44,40),(19,22),(23,17),(38,31),(16,12),(57,53),(33,36),(43,42),(48,51),(11,7),(56,54),(27,26),(62,58),(18,21),(13,15),(8,10),(61,59),(4,6),(2,3),(63,65),(66,67)]
assert all(TAU[s]==t!=s for s,t in PAIRS) and len({frozenset(p) for p in PAIRS})==27==sum(TAU[s]!=s for s in range(70))//2 and TAU[0]==0 and TAU[1]==1

def totalizer(lits,cap,top,mean):
    """queue totalizer; mean[v]=(set of states,k): 'at least k states of the set are unused'. Outputs up to k=cap+1."""
    q=collections.deque([l] for l in lits); cl=[]
    while len(q)>1:
        a,b=q.popleft(),q.popleft(); A,B=mean[a[0]][0],mean[b[0]][0]; m=min(cap+1,len(A)+len(B)); o=list(range(top+1,top+m+1)); top+=m
        for k in range(m): mean[o[k]]=(A|B,k+1)
        cl+=[[-b[j],o[j]] for j in range(min(m,len(b)))]+[[-a[i],o[i]] for i in range(min(m,len(a)))]
        cl+=[[-a[i],-b[j],o[i+j+1]] for i in range(len(a)) for j in range(len(b)) if i+j+1<m]
        q.append(o)
    return cl,q[0],top
def true_below(c,mean,L):
    """clause c holds in every selection with at most L unused states, by the meaning of its variables: the premises give i1+i2+.. unused states in disjoint sets"""
    neg=[mean[-x] for x in c if -x in mean]; pos=[mean[x] for x in c if x in mean]
    if len(neg)+len(pos)!=len(c) or not neg or sum(len(a) for a,_ in neg)!=len(frozenset().union(*(a for a,_ in neg))) or len(pos)>1: return False
    n=sum(k for _,k in neg); return n>L if not pos else frozenset().union(*(a for a,_ in neg))<=pos[0][0] and n>=pos[0][1]
def counter(L,D=D,R=R,top=GEO,S0=S0):
    mean={-(S0+s):(frozenset([s]),1) for s in D+R}
    m=min(L+1,len(D)); c1,a,top=totalizer([-(S0+s) for s in D],m,top,mean); c2,b,top=totalizer([-(S0+s) for s in R],L+1,top,mean)
    # closing: not (R>=L+1), not (D>=i and R>=L+1-i) for i=1..min(L,|D|), not (D>=L+1); premise literals are negated, so leaves appear as +sel
    cl=c1+c2+([[-b[L]]] if len(b)>L else [])+[[-a[i-1],-b[L-i]] for i in range(1,m+1) if i<=L and L-i<len(b)]+([[-a[L]]] if len(a)>L else [])
    M=dict(mean); assert all(true_below(c,M,L) for c in cl)
    return cl,top
def symmetry(top,pairs=PAIRS,S0=S0):
    """LEX: at the first pair (s,t) with different values s is unused and t occupied. e = 'all pairs so far are equal'."""
    cl=[]; g=[]
    for i,(s,t) in enumerate(pairs):
        x,y=S0+s,S0+t; cl.append(g+[-x,y])
        if i<len(pairs)-1: top+=1; cl+=[g+[-x,-y,top],g+[x,y,top]]; g=[-top]
    return cl,top
CF=[s for s in range(2,70) if ST[s][0]<=3 and ST[s][3]==0]; assert len(CF)==18      # C = 3 x 3 box = CF and the fixed states 0, 1 (always used)
def mirror(top,CF=CF,D=D,S0=S0):
    """for i=1..|CF|: not( at least i states of CF unused and at least |D|+1-i states of D used ). Two totalizers; the elements ~s of the second one mean 'state s is used'."""
    mean={-(S0+s):(frozenset([s]),1) for s in CF}; use={S0+s:(frozenset([~s]),1) for s in D}
    c1,a,top=totalizer([-(S0+s) for s in CF],len(CF),top,mean); c2,b,top=totalizer([S0+s for s in D],len(D),top,use)
    assert all(true_below(c,mean,10**9) for c in c1) and all(true_below(c,use,10**9) for c in c2)   # inner clauses: true in every selection
    cl=[[-a[i-1],-b[len(D)-i]] for i in range(1,len(CF)+1)]
    for x,y in cl: (A,i),(B,k)=mean[-x],use[-y]; assert A<=set(CF) and {~z for z in B}<=set(D) and i+k>len(D)   # unused(D) >= unused(C) >= i leaves at most |D|-i < k used states in D
    return c1+c2+cl,top
key=lambda c:tuple(sorted(c))
def read_cnf(raw):
    ls=raw.decode('ascii').split('\n'); assert ls[-1]==''; h=ls[0].split(); assert h[:2]==['p','cnf'] and len(h)==4
    cl=[]
    for l in ls[1:-1]:
        t=[int(x) for x in l.split()]; assert t[-1]==0 and 0 not in t[:-1],l; cl.append(key(t[:-1]))
    assert len(cl)==int(h[3]) and len(cl)>0; return int(h[2]),cl,hashlib.sha256(raw).hexdigest()
def classify(cl,cube,L,rows,nv):
    pend=set(cl); n={}; bad=[]
    def take(k,f): n[k]=len(f); pend.difference_update(f)
    cc,t1=counter(L); sc,t2=symmetry(t1); mc,t3=mirror(t2)
    assert t2<=nv and max(abs(x) for c in cl for x in c)<=nv; bits=dict(cube); assert len(bits)==len(cube) and all(0<=s<70 and b in(0,1) for s,b in cube)
    take('unit',pend&({(S0,),(S0+1,)}|{(S0+s if b else -S0-s,) for s,b in cube}))
    take('counter',pend&set(map(key,cc))); take('symmetry',pend&set(map(key,sc))); take('mirror',pend&set(map(key,mc)))
    ro=[c for c in pend if all(-S0-69<=x<=-S0 for x in c)]; mask=lambda T:sum(1<<s for s in T); J=[mask(r) for r in rows]; ok=[]; no=[]
    for c in ro:
        m=mask([-x-S0 for x in c]); (ok if any(j&m==j for j in J) else no).append(c)
    take('row',ok); pend.difference_update(no); n['row_unjustified']=len(no)
    take('geometry',{c for c in pend if geo.ok(c)}); n['unclassified']=len(pend)
    return n,sorted(pend)[:5],[sorted(-x-S0 for x in c) for c in no]
def data(p): return open(p,'rb').read() if os.path.exists(p) else subprocess.run(['zstd','-dcq',p+'.zst'],check=True,capture_output=True).stdout
if __name__=='__main__':
    import argparse; q=argparse.ArgumentParser(); q.add_argument('dir'); q.add_argument('cube'); q.add_argument('lev',type=int,nargs='?',default=16); q.add_argument('--level',type=int); q.add_argument('--cake',action='store_true'); q.add_argument('--rows',default=A2+'rows_ok.json'); q.add_argument('--out')
    a=q.parse_args(); d=os.path.abspath(a.dir); L=a.level or a.lev; t0=time.time()
    if ':' in a.cube: cube=[tuple(map(int,x.split(':'))) for x in a.cube.split(',')]
    else: cube,=[[tuple(z) for z in x['lits']] for x in json.load(open(A2+'../A3/partition.json')) if x['id']==a.cube]
    raw=open(a.rows,'rb').read(); rows=json.loads(raw); nv,cl,sha=read_cnf(data(d+'/trim.cnf')); n,smp,no=classify(cl,cube,L,rows,nv); v='NONE'
    if a.cake:
        T=f'{A2}chk/run{os.getpid()}'; open(T+'.cnf','wb').write(data(d+'/trim.cnf'))
        with open(T+'.lrat','wb') as f: subprocess.run(['cat',d+'/trim.lrat'] if os.path.exists(d+'/trim.lrat') else ['zstd','-dcq',d+'/trim.lrat.zst'],stdout=f,check=True)
        for heap in (2000,3200,4500):
            r=subprocess.run(['/home/jay/.local/bin/cake_lpr',f'--CML_HEAP_SIZE={heap}','--CML_STACK_SIZE=1000',T+'.cnf',T+'.lrat'],capture_output=True,text=True); o=r.stdout+r.stderr
            if 'heap space exhausted' not in o: break
        v='own run: s VERIFIED UNSAT' if 's VERIFIED UNSAT' in r.stdout.split('\n') and hashlib.sha256(open(T+'.cnf','rb').read()).hexdigest()==sha else o[-300:]
        os.remove(T+'.cnf'); os.remove(T+'.lrat')
    elif os.path.exists(d+'/cert.txt'):
        c=open(d+'/cert.txt').read().split('\n'); w=[l for l in c if l.startswith(f's VERIFIED UNSAT | trim.cnf {sha} |')]; v='cert.txt: s VERIFIED UNSAT' if w and [l for l in c if l][-1]=='CERT_OK' else 'cert.txt: no verdict for this file'
    good=n['unclassified']==0 and n['row_unjustified']==0; cert=good and v.endswith('s VERIFIED UNSAT')
    res=dict(dir=d,cube=cube,level=L,trim_cnf_sha256=sha,clauses=len(cl),kinds=n,unclassified_sample=smp,rows_unjustified=no,rows_file_sha256=hashlib.sha256(raw).hexdigest(),clauses_ok=good,cake_lpr=v,certified=cert,secs=round(time.time()-t0,1))
    json.dump(res,open(a.out or A2+'chk/'+os.path.basename(d)+'.json','w'),indent=1); print(json.dumps({k:(x if k!='rows_unjustified' else len(x)) for k,x in res.items()})); sys.exit(0 if cert else 1)
