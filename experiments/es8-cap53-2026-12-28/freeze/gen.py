"""gen.py: writes the frozen formula of the campaign 'at most 16 unused states' (N(8;6,6) <= 53).
  gen.py geo           -> geometry.txt (all state clauses, in the order of the Lean list eagerStream ++ quadStream)
  gen.py tail L OUT    -> rows, counter 'at most L unused', colour-exchange block, mirror block (the campaign uses L = 16)
  gen.py cubes         -> cubes.tsv (index, id, literals) from partition.json, checked to be the leaves of one split tree, in tree order (used child first)
  gen.py hash TAIL OUT -> sha256 of the complete text of every cube: header, geometry.txt, units, TAIL
Text of cube c = 'p cnf NV NC' + geometry.txt + units (sel 0, sel 1, literals of c) + tail."""
import sys,os,json,hashlib,itertools
os.environ.update(ETV_A='4',ETV_B='4'); H=os.path.dirname(os.path.abspath(__file__))+'/'; sys.path.insert(0,H+'src'); sys.dont_write_bytecode=True
S0=988541; TOP=1647026
line=lambda c:' '.join(map(str,c))+' 0\n'
def geo():
    import lazymono; from coupled5 import BAD4
    f=open(H+'geometry.txt','w'); n=[0]
    def emit(c): f.write(line(c)); n[0]+=1
    E=lazymono.LazyMono(emit=emit); assert E.sel==list(range(S0,S0+70)) and E.top==TOP; f.close(); print('eager clauses',n[0],flush=True)
    can=E.can; bef=E.bef.tolist(); ori=E.ori.tolist(); C=E.C.tolist(); U=E.U.tolist(); R=range(70)
    def part(a):
        g=open(f'{H}q{a}.part','w'); k=0
        for b,c in itertools.permutations([x for x in R if x!=a and can[a][x]],2):
            if not can[b][c]: continue
            for d in R:
                if d in (a,b,c) or not (can[a][d] and can[b][d] and can[c][d]): continue
                k+=1; e=f' -{S0+a} -{S0+b} -{S0+c} -{S0+d} 0\n'; x,y,z=-bef[a][b],-bef[b][c],-bef[c][d]; p=f'{x} {y} {z}'; t=(ori[a][b][c],ori[a][b][d],ori[a][c][d],ori[b][c][d]); o=t[3]
                g.write(''.join(p+''.join(f' {-v if s else v}' for v,s in zip(t,B))+e for B in BAD4)+''.join(f'{-C[k_][a][b][c]} {z} {o} {C[k_+1][a][c][d]}{e}{-U[k_][a][b][c]} {z} {-o} {U[k_+1][a][c][d]}{e}' for k_ in (3,4)))
        g.close(); return k
    pids=[]; todo=list(R); W=int(os.environ.get('NPROC','12'))
    for w in range(W):
        pid=os.fork()
        if pid==0:
            json.dump([part(a) for a in todo[w::W]],open(f'{H}k{w}.part','w')); os._exit(0)
        pids.append(pid)
    for p in pids: assert os.waitpid(p,0)[1]==0
    k=sum(sum(json.load(open(f'{H}k{w}.part'))) for w in range(W)); print('ordered quadruples',k,'geometry clauses',n[0]+12*k)
def tail(L,out):
    import p2_sb,etv_common as ec; from pysat.card import ITotalizer
    lay=json.load(open(H+'src/lay_hhhhhh.json')); assert lay['sel'][0]==S0 and lay['mono_top']==TOP and list(ec.FIXED_OCC)==[0,1]; ST=[tuple(s) for s in ec.STATES]; top=TOP
    cl=[[-S0-x for x in r] for r in lay['row_list']]; n=[len(cl)]
    D=[i for i in range(2,70) if ST[i][0]==4 and ST[i][3]>=1]; R=[i for i in range(2,70) if i not in D]; C=[i for i in range(2,70) if ST[i][0]<=3 and ST[i][3]==0]; assert (len(D),len(R),len(C))==(20,48,18)
    a=ITotalizer(lits=[-S0-i for i in D],ubound=min(L+1,20),top_id=top); top=a.top_id; b=ITotalizer(lits=[-S0-i for i in R],ubound=L+1,top_id=top); top=b.top_id
    cl+=a.cnf.clauses+b.cnf.clauses+[[-b.rhs[L]]]+[[-a.rhs[i],-b.rhs[L-1-i]] for i in range(min(L,20))]+([[-a.rhs[L]]] if L<20 else []); n.append(len(cl))
    sb,top=p2_sb.sb_clauses({i:S0+i for i in range(70)},lay['sb_pairs'],top); cl+=sb; n.append(len(cl))
    a=ITotalizer(lits=[-S0-i for i in C],ubound=18,top_id=top); top=a.top_id; b=ITotalizer(lits=[S0+i for i in D],ubound=20,top_id=top); top=b.top_id
    cl+=a.cnf.clauses+b.cnf.clauses+[[-a.rhs[i-1],-b.rhs[20-i]] for i in range(1,19)]; n.append(len(cl))
    open(out,'w').write(''.join(map(line,cl))); json.dump(dict(level=L,nv=top,clauses=len(cl),rows=n[0],counter=n[1]-n[0],exchange=n[2]-n[1],mirror=n[3]-n[2],pairs=lay['sb_pairs']),open(out+'.json','w')); print(L,top,n)
def cubes():
    P=json.load(open(H+'partition.json')); d={tuple(map(tuple,x['lits'])):x for x in P}; o=[]
    def walk(pre):
        if pre in d: o.append(d[pre]); return
        s={k[len(pre)][0] for k in d if k[:len(pre)]==pre}; assert len(s)==1,pre; s=s.pop(); walk(pre+((s,1),)); walk(pre+((s,0),))
    walk(()); assert len(o)==len(P)==len(d)==609
    open(H+'cubes.tsv','w').write(''.join(f"{i}\t{x['id']}\t{','.join(f'{s}:{b}' for s,b in x['lits'])}\n" for i,x in enumerate(o))); print('cubes',len(o),'one split tree, every node has both children')
def unit(c): return f'{S0} 0\n{S0+1} 0\n'+''.join(f'{(1 if b else -1)*(S0+s)} 0\n' for s,b in c)
def rd(): return [(int(i),n,[tuple(map(int,z.split(':'))) for z in l.split(',')]) for i,n,l in (x.rstrip('\n').split('\t') for x in open(H+'cubes.tsv'))]
def hsh(t,out):
    T=open(t,'rb').read(); nv=json.load(open(t+'.json'))['nv']; ng=int(open(H+'geometry.count').read()); nt=T.count(b'\n'); Q=rd(); hs={}; ks=sorted({len(c) for _,_,c in Q})
    h={k:hashlib.sha256(f'p cnf {nv} {ng+2+k+nt}\n'.encode()) for k in ks}
    import threading
    def go(k):
        with open(H+'geometry.txt','rb') as f:
            while b:=f.read(1<<24): h[k].update(b)
    th=[threading.Thread(target=go,args=(k,)) for k in ks]; [x.start() for x in th]; [x.join() for x in th]     # sha256 releases the lock
    with open(out,'w') as g:
        for i,n,c in Q: x=h[len(c)].copy(); x.update(unit(c).encode()+T); g.write(f'{x.hexdigest()}  {i}  {n}\n')
if __name__=='__main__':
    a=sys.argv[1:]; {'geo':geo,'tail':lambda:tail(int(a[1]),a[2]),'cubes':cubes,'hash':lambda:hsh(a[1],a[2])}[a[0]]()
