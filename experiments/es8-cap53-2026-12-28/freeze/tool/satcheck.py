"""satcheck.py DIR: DIR/model (true variables) -> decoded map (dec.py) -> brute-force check of the definition (check66.py, no shared code)."""
import sys,os,subprocess,itertools; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H); from check66 import check
d=sys.argv[1]; r=subprocess.run([sys.executable,'-B',H+'/dec.py',d],capture_output=True,text=True); print(r.stdout.strip())
if os.path.exists(d+'/map.sign'):
    t=open(d+'/map.sign').read().split(); n=int(t[0]); s=t[1] if n>2 else ''; V=dict(zip(itertools.combinations(range(n),3),s)); b=check(n,lambda i,j,k:V[i,j,k]=='+'); print('brute force:',n,'points',"ACCEPTED: sign map without 6-cap, 6-cup, octagon" if b is None else 'REJECTED '+b)
else: print('decoder: NO valid map in this model')
