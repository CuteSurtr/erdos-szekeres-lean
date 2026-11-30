#!/usr/bin/env python3
"""subset.py CORE.cnf FULL.cnf   every clause of CORE (as a set of literals) is a clause of FULL; same or smaller variable range."""
import sys
def clauses(p):
    cur=[]
    for line in open(p):
        if line[0] in 'cp': continue
        for x in line.split():
            v=int(x)
            if v: cur.append(v)
            else: yield frozenset(cur); cur=[]
need={}
for c in clauses(sys.argv[1]): need[c]=need.get(c,0)+1
n=len(need); left=set(need)
for c in clauses(sys.argv[2]): left.discard(c)
print(f'core clauses {sum(need.values())} (distinct {n}), not in the full formula: {len(left)}')
sys.exit(0 if not left else 1)
