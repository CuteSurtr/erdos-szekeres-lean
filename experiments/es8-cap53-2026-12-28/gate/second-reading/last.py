import re
F='/home/jay/research/data/es8-cap53-20261228/freeze'
T=[list(map(int,l.split()))[:-1] for l in open(F+'/tail_L16.txt')]; S=988541; new=lambda cl:{abs(x) for c in cl for x in c if not S<=abs(x)<S+70}
b=[new(T[i:j]) for i,j in ((0,15648),(15648,16862),(16862,16941),(16941,17466))]; print('new variables rows/counter/exchange/mirror',[(len(x),min(x,default=0),max(x,default=0)) for x in b])
assert sum(map(len,b))==len(set().union(*b)) and set().union(*b)==set(range(1647027,1647531)); print('disjoint, together exactly 1647027..1647530')
r=re.compile(r's VERIFIED UNSAT [0-9.]+ s \d+ KB\s*'); r2=re.compile(r's UNSATISFIABLE Command exited with non-zero status 20 [0-9.]+\s*|s UNSATISFIABLE Command terminated by signal 13 [0-9.]+\s*')
for fn in ('new76.res','min.res'):
    L=[l.split(' | ') for l in open(fn)]; print(fn,len(L),'ids',len({l[0] for l in L}),'exact checker line',sum(bool(r.fullmatch(l[4])) for l in L),'exact solver line',sum(bool(r2.fullmatch(l[3])) for l in L))
