"""Read the longest cup and cap for a common pair of endpoints and return their vertex set."""
from itertools import combinations
import json
from pathlib import Path
import sys
def read_witness(path,n,maximum):
    high=path.joinpath("heights.hex").read_bytes()
    ends=path.joinpath("ends.hex").read_bytes()
    bits=path.joinpath("orientations.hex").read_bytes()
    def rank(i,j,k):return k*(k-1)*(k-2)//6+j*(j-1)//2+i
    def value(buf,i):return int(chr(buf[i]),16)
    def sign(i,j,k):
        r=rank(i,j,k);return value(bits,r//4)>>(r%4)&1
    def length(s,h,i,j):return 2 if h==i else value(high,2*rank(h,i,j)+s)
    def endpoint(s,h,j):return value(ends,2*(h*n+j)+s)
    h,e=next((h,e) for h in range(n) for e in range(h+1,n) if endpoint(0,h,e)+endpoint(1,h,e)-2==maximum)
    def chain(side):
        j=e;goal=endpoint(side,h,e)
        i=next(i for i in range(h,e) if length(side,h,i,e)==goal)
        back=[j,i]
        while h!=i:
            k=next(k for k in range(h,i) if sign(k,i,j)==side and length(side,h,k,i)==goal-1)
            back.append(k)
            j,i,goal=i,k,goal-1
        return list(reversed(back))
    chain0,chain1=chain(0),chain(1)
    ids=sorted(set(chain0+chain1))
    if len(ids)!=maximum:raise ValueError("Convex chain sizes differ")
    for i,j,k,l in combinations(ids,4):
        a,b,c,d=sign(i,j,k),sign(i,j,l),sign(i,k,l),sign(j,k,l)
        if sum((1-d,c,1-b,a))!=2:raise ValueError("Witness contains a nonconvex quadruple")
    return ids
if __name__=="__main__":
    root=Path(sys.argv[1]);out={}
    for r in json.loads((root/"cases.json").read_bytes()):
        out[r["case"]]=read_witness(root/r["case"],r["n"],r["claimed_maximum"])
    (root/"witnesses.json").write_text(json.dumps(out,indent=2)+"\n")
    print(len(out),"convex witnesses",flush=True)
