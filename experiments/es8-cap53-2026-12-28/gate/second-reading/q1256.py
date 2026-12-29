import sys,json,random
from fractions import Fraction
from st import *
F=sys.argv[1]
# Q1
cu=[[tuple(map(int,z.split(':'))) for z in l.rstrip('\n').split('\t')[2].split(',')] for l in open(F+'/cubes.tsv')]
assert len(cu)==609 and [int(l.split('\t')[0]) for l in open(F+'/cubes.tsv')]==list(range(609))
for c in cu: assert len({s for s,_ in c})==len(c) and all(0<=s<70 and b in(0,1) for s,b in c)
D=[dict(c) for c in cu]
assert all(any(s in D[j] and D[j][s]!=b for s,b in cu[i]) for i in range(609) for j in range(i))
print('Q1 pairwise disjoint; measure',sum(Fraction(1,2**len(c)) for c in cu),'lens',min(map(len,cu)),max(map(len,cu)),'uses state 0/1:',any(s<2 for c in cu for s,_ in c))
# tail
T=[list(map(int,l.split())) for l in open(F+'/tail_L16.txt')]; assert all(c[-1]==0 and 0 not in c[:-1] for c in T); T=[c[:-1] for c in T]
print('tail',len(T),'max var',max(abs(x) for c in T for x in c))
rows=T[:15648]; cnt=T[15648:15648+1214]; ex=T[15648+1214:15648+1214+79]; mi=T[15648+1214+79:]; print(len(rows),len(cnt),len(ex),len(mi))
assert all(-x-S0 in range(70) for r in rows for x in r); R=[frozenset(-x-S0 for x in r) for r in rows]
new=[frozenset(r) for r in json.load(open(F+'/new76.json'))]; print('76 rows:',len(set(new)),'all in tail:',set(new)<=set(R),'distinct tail rows',len(set(R)))
allr=set(R); print('rows whose tau image is a row',sum(frozenset(TAU[s] for s in r) in allr for r in R),'new closed:',sum(frozenset(TAU[s] for s in r) in set(new) for r in new))
print('new76 minimal among themselves',sum(not any(q<r for q in new) for r in new),'containing another tail row',sum(any(q<r for q in R) for r in new),'sizes',sorted(map(len,new)))
json.dump([sorted(r) for r in R],open('rows.json','w'))
# semantic reading of a totalizer block: every new variable z gets (S,k)= "at least k of the literals in S are true"
def semantics(cl,base):
    """base: literal -> (frozenset({lit}),1). returns meaning of new variables; proves each clause with a positive new variable"""
    M=dict(base); isnew=lambda v:v>S0+69
    heads={}; neg=[]
    for c in cl:
        p=[x for x in c if x>0 and isnew(x)]
        assert len(p)<=1
        (heads.setdefault(p[0],[]) if p else neg).append(c)
    todo=set(heads)
    def body(c,z): return [-x for x in c if x!=z]
    while todo:
        pr=0
        for z in sorted(todo):
            bs=[body(c,z) for c in heads[z]]
            if all(all(x in M for x in b) for b in bs):
                S=frozenset().union(*[M[x][0] for b in bs for x in b]); ks=[]
                for b in bs:
                    assert sum(len(M[x][0]) for x in b)==len(frozenset().union(*[M[x][0] for x in b]))   # disjoint parts
                    ks.append(sum(M[x][1] for x in b))
                M[z]=(S,min(ks)); todo.discard(z); pr=1
                M[z]=(S,min(ks)); heads_ok[z]=(min(ks),max(ks),len(bs))
        assert pr,('cycle',len(todo))
    return M,neg,heads
heads_ok={}
base={-(S0+i):(frozenset([-(S0+i)]),1) for i in range(70)}
M,neg,H=semantics(cnt,base)
D20=[i for i in range(2,70) if ST[i][0]==4 and ST[i][3]>=1]; C18=[i for i in range(2,70) if ST[i][0]<=3 and ST[i][3]==0]; R48=[i for i in range(2,70) if i not in D20]
print('sizes D,R,C',len(D20),len(R48),len(C18),'new vars counter',len(H),'pure negative clauses',len(neg),'equal thresholds in all clauses:',all(a==b for a,b,_ in heads_ok.values()))
pairs=set()
for c in neg:
    ms=[M[-x] for x in c]; sets=[frozenset(-x-S0 for x in m[0]) for m in ms]; tot=sum(m[1] for m in ms)
    assert all(s in (frozenset(D20),frozenset(R48)) for s in sets) and len(set(sets))==len(sets)
    assert tot==17,(tot)
    pairs.add(tuple(sorted((('D' if s==frozenset(D20) else 'R'),m[1]) for s,m in zip(sets,ms))))
print('final counter clauses all say: count_D>=x and count_R>=y refused with x+y=17:',sorted(pairs))
assert {(17-y if y<17 else 0) for t in pairs for q,y in t if q=='R'}==set(range(0,17)) and (('D',17),) in pairs
# refusing direction: for each node (S,k) every split k1+k2=k is present
def complete(M,H):
    nodes={}
    for z in H: nodes.setdefault(M[z][0],{})[M[z][1]]=z
    kids={}
    for z in H:
        for c in H[z]:
            b=[-x for x in c if x!=z]
            for x in b:
                if M[x][0]!=M[z][0]: kids.setdefault(M[z][0],set()).add(M[x][0])
    bad=0
    for S,ks in nodes.items():
        A,B=kids[S]; assert len(A)+len(B)==len(S) and not A&B
        def thr(P):
            d={M[x][1]:x for x in (list(H) + list(base2)) if M[x][0]==P}; return d
        a,b=thr(A),thr(B)
        for k,z in ks.items():
            cs={frozenset(c) for c in H[z]}
            for k1 in range(0,k+1):
                k2=k-k1
                if k1>len(A) or k2>len(B): continue
                if (k1 and k1 not in a) or (k2 and k2 not in b): bad+=1; continue
                want=frozenset(([-a[k1]] if k1 else [])+([-b[k2]] if k2 else [])+[z])
                if want not in cs: bad+=1
        if sorted(ks)!=list(range(1,max(ks)+1)): bad+=1
    return bad,{len(S):max(ks) for S,ks in nodes.items()}
base2=list(base); print('refusing direction: missing splits',complete(M,H))
# exchange block
top=max(abs(x) for c in cnt for x in c); pr=json.load(open(F+'/tail_L16.txt.json'))['pairs']; print('pairs',len(pr),'tau-pairs',all(TAU[s]==t!=s for s,t in pr),'orbits hit',len({frozenset(p) for p in pr}),'self conj',sum(TAU[s]==s for s in range(70)))
# own form: e_j new vars in order
exs={frozenset(c) for c in ex}; want=set(); e=None
for j,(s,t) in enumerate(pr):
    g=[] if e is None else [-e]
    want.add(frozenset(g+[-(S0+s),S0+t]))
    if j<26: top+=1; want|={frozenset(g+[-(S0+s),-(S0+t),top]),frozenset(g+[S0+s,S0+t,top])}; e=top
print('exchange block = lex form',exs==want,len(ex),len(want),'fresh vars', min(abs(x) for c in ex for x in c if abs(x)>S0+69)>max(abs(x) for c in cnt for x in c))
# mirror block
heads_ok={}
base={**{-(S0+i):(frozenset([-(S0+i)]),1) for i in range(70)},**{(S0+i):(frozenset([(S0+i)]),1) for i in range(70)}}
# positive selectors never are heads: they are not new
M2,neg2,H2=semantics(mi,base); q=set()
for c in neg2:
    d={}
    for x in c:
        S,k=M2[-x]
        if all(l<0 for l in S): assert frozenset(-l-S0 for l in S)==frozenset(C18); d['unC']=k
        else: assert all(l>0 for l in S) and frozenset(l-S0 for l in S)==frozenset(D20); d['usedD']=k
    q.add((d.get('unC',0),d.get('usedD',0)))
print('mirror final clauses refuse (unC>=i and usedD>=j):',sorted(q)); assert q=={(i,21-i) for i in range(1,19)}
print('fresh vars',min(H2)>top, 'max',max(H2)); base2=list(base); print('mirror refusing direction missing',complete(M2,H2))
print('D tau-closed',{TAU[s] for s in D20}==set(D20),'C tau-closed',{TAU[s] for s in C18}==set(C18))
print('tau image of row / counters: D,R sizes ok')
