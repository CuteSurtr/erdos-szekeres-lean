"""notest.py: the tail is exactly rows + counter + exchange + mirror as defined in the pilot checker (own code, no pysat); every row is justified; no other clause. A second program for the same claim: sets order / sets cmp."""
import sys,json; O='/home/jay/research/data/es8-4h-20261228/A2/'; sys.path.insert(0,O); import chk
H=sys.path[0]; F='/home/jay/research/data/es8-cap53-20261228/freeze/'
T=[tuple(map(int,l.split()[:-1])) for l in open(F+'tail_L16.txt')]; J=json.load(open(F+'tail_L16.txt.json')); k=chk.key
a,b,c,d=J['rows'],J['counter'],J['exchange'],J['mirror']; assert len(T)==a+b+c+d; R,Cn,X,M=T[:a],T[a:a+b],T[a+b:a+b+c],T[a+b+c:]
cc,t1=chk.counter(16); sc,t2=chk.symmetry(t1); mc,t3=chk.mirror(t2); same=lambda x,y:sorted(map(k,x))==sorted(map(k,y))
print('counter',same(Cn,cc),'exchange',same(X,sc),'mirror',same(M,mc),'last variable',t3,J['nv']); assert same(Cn,cc) and same(X,sc) and same(M,mc) and t3==J['nv'] and [tuple(p) for p in J['pairs']]==chk.PAIRS
ok=[sum(1<<s for s in r) for r in json.load(open(F+'rows_ok.json'))]; n=0
for r in R:
    assert all(-chk.S0-69<=x<=-chk.S0 for x in r) and len(set(r))==len(r); m=sum(1<<(-x-chk.S0) for x in r); n+=any(j&m==j for j in ok)
new=[sorted(x) for x in json.load(open(F+'new76.json'))]; S={tuple(sorted(-x-chk.S0 for x in r)) for r in R}; print('rows',len(R),'different',len(S),'with a justified row inside',n,'| the 76:',sum(tuple(x) in S for x in new)); assert n==len(R)==len(S)==15648 and all(tuple(x) in S for x in new); print('NO FOREIGN CLAUSE IN THE TAIL')
