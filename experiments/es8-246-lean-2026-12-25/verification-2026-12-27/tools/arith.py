"""arith.py: cost of the rounded 246 certificate read from the public Lean files (own parser): C = sum y*cap over the 3,510 rows, slack sum over the 462 words, final value and share of each kind of input"""
import re,collections
from fractions import Fraction as Q
d='/home/jay/research/data/verify246-20261227/clone/experiments/es8-246-lean-2026-12-25/Split/'; rd=lambda f:open(d+f).read()
fam={int(a):(b,int(c)) for a,b,c in re.findall(r'^def f(\d+)d : FamD := ⟨(.*), 0x[0-9a-f]+, (\d+)⟩$',rd('A244Fam.lean'),re.M)}
rows=[m.groups() for m in re.finditer(r'^def r(\d+)d : RowD := ⟨(.*)⟩$',rd('A244Rows.lean'),re.M)]; R={}
for i,b in rows: t=b.split(', '); R[int(i)]=(int(t[-2]),int(t[-1]))
assert sorted(R)==list(range(3510)) and sorted(fam)==list(range(366)),(len(R),len(fam)); print('fields of a row',len(rows[0][1].split(', ')),'last two (multiplier, family):',R[0])
C=sum(y*fam[f][1] for y,f in R.values()); print('C',C,C==242889344392)
sk=int(re.search(r'SK : ℕ := (0x[0-9a-f]+)',rd('A244RowsOk.lean'))[1],16)
D=2*10**9; z,q,S,yI,b1,b2=908022980,5,41061282,166,99586071,99586071; T=2*(C+54*yI)+z*q+S-2*(b1+b2); print('value',Q(T,D),float(Q(T,D)),'< 245:',T<245*D,' condition of the theorem:',2*(C+54*yI)+z*q+S<245*D+2*(b1+b2))
g=collections.Counter()
for y,f in R.values():
    s,c=fam[f]; k='five rows' if s.startswith('.b5') and c==23 else 'middle window' if s.startswith('.b5') else 'box' if '.box' in s else 'word' if '.word' in s else 'window'; g[k,c]+=y
for k in sorted(g): print(k[0],'cap',k[1],'share',round(2*g[k]*k[1]/D,4),'change of the bound if cap+1',round(2*g[k]/D,5))
