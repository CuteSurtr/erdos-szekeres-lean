"""Find integer semidefinite orientation witnesses for original clauses missing a saved certificate."""
import argparse
from fractions import Fraction
from functools import reduce,lru_cache
from itertools import combinations
from math import gcd,lcm
import gzip,json,os,time,warnings
from pathlib import Path
for name in ('OPENBLAS_NUM_THREADS','MKL_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS','RAYON_NUM_THREADS'):os.environ[name]='1'
import numpy as np
import scipy.linalg as la
from scipy.optimize import linprog
import cvxpy as cp


def sha(data):
    import hashlib
    return hashlib.sha256(data).hexdigest()


@lru_cache(None)
def coordinates(v):
    i,k=divmod(v,6)
    a=np.eye(20,dtype=int)[i];b=np.eye(20,dtype=int)[i+10]
    for _ in range(k):a,b=-b,a+b
    return a,b


@lru_cache(None)
def area(triple):
    (ax,ay),(bx,by),(cx,cy)=map(coordinates,triple)
    product=np.outer(bx-ax,cy-ay)-np.outer(by-ay,cx-ax)
    return product+product.T


def exact_psd(matrix):
    a=[[int(x) for x in row] for row in matrix]
    if a!=[list(row) for row in zip(*a)]:raise ValueError("asymmetric form")
    prev=1
    while a:
        pivot=a[0][0]
        if pivot<0:return False
        if pivot==0:
            if any(a[0]):return False
            a=[row[1:] for row in a[1:]];continue
        tail=[[pivot*a[i][j]-a[i][0]*a[0][j] for j in range(1,len(a))] for i in range(1,len(a))]
        if any(v%prev for row in tail for v in row):raise ArithmeticError("Inexact elimination")
        a=[[v//prev for v in row] for row in tail];prev=pivot
    return True


def integer(ws):
    a=reduce(lcm,(v.denominator for v in ws),1)
    vals=[int(v*a) for v in ws];d=reduce(gcd,vals,0)
    if not d or min(vals)<0:return None
    return [v//d for v in vals]


def check(mats,weights):
    if weights is None or not any(weights) or min(weights)<0:return None
    q=sum((int(w)*m.astype(object) for w,m in zip(weights,mats) if w),np.zeros((20,20),dtype=object))
    return weights if exact_psd(q) else None


def pivots(rows):
    if not rows.size:return []
    _,r,p=la.qr(rows.astype(float),mode="economic",pivoting=True)
    diag=np.abs(np.diag(r))
    rank=sum(diag>max(1e-9,max(diag,default=0)*1e-9))
    return list(map(int,p[:rank]))


def particular(eqs,target,approx):
    # Round free coordinates, then solve every required linear equality exactly.
    ids=pivots(eqs.T);a=eqs[ids,:]
    piv=pivots(a);free=[j for j in range(a.shape[1]) if j not in set(piv)]
    if len(ids)!=len(piv):return
    rows=[[Fraction(int(a[i,j])) for j in [*piv,*free]]+[Fraction(int(target[ids[i]]))] for i in range(len(ids))]
    for k in range(len(piv)):
        j=next((i for i in range(k,len(rows)) if rows[i][k]),None)
        if j is None:return
        rows[j],rows[k]=rows[k],rows[j];p=rows[k][k];rows[k]=[v/p for v in rows[k]]
        for i,row in enumerate(rows):
            if i!=k and row[k]:
                scale=row[k];rows[i]=[v-scale*b for v,b in zip(row,rows[k])]
    for den in (10000,1000000,100000000,10000000000):
        ws=[Fraction(0)]*len(approx)
        for j in free:ws[j]=Fraction(round(approx[j]*den),den)
        for k,j in enumerate(piv):
            ws[j]=rows[k][-1]-sum((rows[k][len(piv)+i]*ws[l] for i,l in enumerate(free)),Fraction(0))
        if min(ws)<0:continue
        w=integer(ws)
        if w is not None and all(sum(int(v)*wi for v,wi in zip(row,w))==int(b)*sum(w) for row,b in zip(eqs,target)):
            yield w


def simple(x):
    if x is None or not np.all(np.isfinite(x)):return
    x=np.maximum(x,0);x=x/max(float(np.max(x)),1e-15)
    for scale in (2,10,100,1000,10000,1000000,100000000):
        v=[int(round(a*scale)) for a in x]
        g=reduce(gcd,v)
        if g:yield [i//g for i in v]


def find(cut,triples):
    mats=np.array([(1 if literal>0 else -1)*area(triples[abs(literal)]) for literal in cut])
    rr,cc=np.triu_indices(20);eq=mats[:,rr,cc].T
    lin=np.vstack([eq,np.ones(len(cut),dtype=int)])
    rhs=np.zeros(len(lin),dtype=int);rhs[-1]=1
    lp=linprog(np.zeros(len(cut)),A_eq=lin,b_eq=rhs,bounds=(0,None),method="highs")
    if lp.success:
        hit=np.flatnonzero(lp.x>1e-8)
        for part in particular(lin[:,hit],rhs,lp.x[hit]):
            w=[0]*len(cut)
            for i,weight in zip(hit,part):w[i]=weight
            if check(mats,w):return "linear",w
    cols=sorted(pivots(mats.reshape(-1,20)))
    small=mats[:,cols,:][:,:,cols];dim=len(cols)
    x=cp.Variable(len(cut),nonneg=True);t=cp.Variable()
    m=cp.reshape(small.reshape(len(cut),-1).T@x,(dim,dim),order="C")
    prob=cp.Problem(cp.Maximize(t),[cp.sum(x)==1,m>>t*np.eye(dim)])
    try:
        with warnings.catch_warnings():
            warnings.simplefilter("ignore");prob.solve(solver="CLARABEL",max_threads=1,max_iter=140)
    except Exception:return "solver-error",None
    if x.value is None or t.value is None or t.value<-1e-7:return "infeasible",None
    weights=np.array(x.value).flatten()
    for w in simple(weights):
        if check(mats,w):return "positive",w
    # A zero eigenvalue can encode an exact rational face of the cone. Recover its
    # null subspace in pivot coordinates and enforce those equalities while rounding.
    q=np.tensordot(weights,small,axes=1);ev,basis=np.linalg.eigh(q);largest=max(np.max(np.abs(ev)),1e-12)
    for tol in (1e-7,1e-5,3e-4):
        null=basis[:,ev<max(1e-9,tol*largest)]
        if null.shape[1] in (0,dim):continue
        indices=pivots(null.T)
        if len(indices)!=null.shape[1]:continue
        normal=la.solve(null[indices,:].T,null.T).T
        for bound in (1,2,4,12,48):
            fr=[[Fraction(float(a)).limit_denominator(bound) for a in row] for row in normal]
            if max(abs(float(z)-v) for row,vs in zip(fr,normal) for z,v in zip(row,vs))>0.012:continue
            vals=[]
            for col in zip(*fr):
                mult=reduce(lcm,(a.denominator for a in col),1);vals.append([int(a*mult) for a in col])
            nmat=np.array(vals,dtype=np.int64).T
            kernels=(small@nmat).reshape(len(cut),-1).T
            equations=np.vstack([kernels,np.ones(len(cut),dtype=int)])
            targets=np.zeros(len(equations),dtype=int);targets[-1]=1
            for thr in (1e-8,1e-6,1e-4,1e-3):
                hit=np.flatnonzero(weights>thr)
                if not len(hit):continue
                for part in particular(equations[:,hit],targets,weights[hit]):
                    w=[0]*len(cut)
                    for i,weight in zip(hit,part):w[i]=weight
                    if check(mats,w):return "exact-face",w
    return "unresolved",None


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("rows",type=Path);p.add_argument("bindings",type=Path);p.add_argument("out",type=Path)
    p.add_argument("--limit",type=int);args=p.parse_args()
    if sha(args.rows.read_bytes()) != "bb7ba1a26632812dcdf0f9b5706117c20d2fd0399c5e3db0024c0863dc36d24f" or sha(args.bindings.read_bytes()) != "a845196bdc771ae4a62c09a7c7b4672e6ff067d3ea1dece16cd9c0316905ce63":raise ValueError("Historical inputs differ")
    clauses=args.rows.read_bytes().splitlines()
    with gzip.open(args.bindings,"rt") as f:
        ids=[r[1] for r in map(json.loads,f) if r[0]=="cuts.clauses" and r[2]=="no matching saved arithmetic witness"]
    def rot(t,k):return tuple(sorted(6*(v//6)+(v%6+k)%6 for v in t))
    unique=sorted({min(rot(t,k) for k in range(6)) for t in combinations(range(60),3)})
    if len(unique)!=5710 or len(ids)!=309 or len(set(ids))!=len(ids):raise ValueError('Unexpected unresolved-row inventory')
    triples={i+1:t for i,t in enumerate(unique)}
    args.out.mkdir(exist_ok=True,parents=True)
    for i,row in enumerate(ids):
        if args.limit is not None and i>=args.limit:break
        output=args.out/(str(row)+".json")
        if output.is_file():continue
        line=clauses[row-1];cl=list(map(int,line.split()));assert cl.pop()==0 and len(cl)==len(set(cl))
        start=time.monotonic();kind,w=find(cl,triples)
        cert=[[*triples[abs(lit)],abs(lit),int(lit<0),wt] for lit,wt in zip(cl,w or []) if wt]
        result=dict(row=row,method=kind,records=cert,source_sha256=sha(line),seconds=round(time.monotonic()-start,3))
        temp=output.with_suffix('.writing');temp.write_text(json.dumps(result,separators=(',',':'))+'\n');os.replace(temp,output)
        print(row,kind,len(cert),result["seconds"],flush=True)

if __name__=="__main__":main()
