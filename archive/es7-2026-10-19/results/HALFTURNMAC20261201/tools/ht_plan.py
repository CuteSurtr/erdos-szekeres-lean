#!/usr/bin/env python3
"""Freeze the list of half-turn cases that have no local machine-checked proof: plan.json (reads git objects only)."""
import csv,io,itertools,json,collections,hashlib,os,re,subprocess
W='<work>'; P='<repository>'; C='c397989e9508bf579b98d5ef699f7875501b1b8f'; R='archive/es7-2026-10-19/results'
g=lambda *a: subprocess.check_output(['git',*a],cwd=P)
show=lambda p: g('show',f'{C}:{p}')
recs=collections.defaultdict(list)
for p in g('ls-tree','-r','--name-only',C,R).decode().split('\n'):
    if re.search(r'/C2P[0-9]*/[^/]+/out\.jsonl$',p):
        for i,l in enumerate(show(p).splitlines(),1):
            if l.strip(): j=json.loads(l); recs[j['unit']].append(dict(path=p,line=i,status=j.get('status'),cnf_sha256=j.get('cnf_sha256'),solve_s=j.get('solve_s'),proof_bytes=j.get('proof_bytes'),proof_sha256=j.get('proof_sha256'),cake_lpr=j.get('cake_lpr'),lrat_check=j.get('lrat_check')))
for i,r in enumerate(csv.DictReader(io.StringIO(show(R+'/C2C34/logs/p8_units.tsv').decode()),delimiter='\t'),2):
    recs[r['unit']].append(dict(path=R+'/C2C34/logs/p8_units.tsv',line=i,status=r.get('status'),cnf_sha256=r.get('cnf_sha256') or None,solve_s=r.get('solve_s'),proof_bytes=r.get('proof_bytes'),proof_sha256=r.get('proof_sha256'),cake_lpr=r.get('cake_lpr'),lrat_check=r.get('lrat_check')))
hull={}
for l in show(R+'/C2C34/cubes.txt').decode().splitlines():
    f=l.split()
    if f: hull[f[0]]=list(map(int,f[1:]))
cubes={a:{l.split()[0]:list(map(int,l.split()[1:])) for l in show(f'{R}/C2P/cubes/P{a}_cubes.txt').decode().splitlines() if l.strip()} for a in range(1,9)}
D="<verification>/Erdős–Szekeres proofs/Archived SAT formulas"
orig={r['case'] for r in json.load(open(D+'/Central34 proof availability.json'))['records']}
regen={f[:-7] for f in os.listdir(D+'/Regenerated central34 cases') if f.endswith('.tar.xz')}
have=orig|regen; plan=[]; closed=0
good=lambda n:[r for r in recs[n] if r['status']=='UNSATISFIABLE']
for a in range(1,9):
    inner=[i for i in range(1,17) if i!=a]; subs=[tuple(x) for k in (2,3) for x in itertools.combinations(inner,k)]
    nm=lambda V:f'P{a}_'+'-'.join(map(str,sorted(V))); f=lambda V:tuple(sorted((a-i)%17 for i in V)); orb={}
    assert sorted(cubes[a])==sorted(map(nm,subs))
    for V in subs: orb.setdefault(min(nm(V),nm(f(V))),set()).update({nm(V),nm(f(V))})
    for k,m in sorted(orb.items()):
        if m&have: closed+=1; continue
        c=sorted(((float(r['solve_s']),n,i) for n in m for i,r in enumerate(good(n)) if r['solve_s']),key=lambda x:(x[0],x[1]))
        s,n,i=c[0]; plan.append(dict(name=n,kind='orbit',orbit=k,members=sorted(m),clauses=[[u] for u in cubes[a][n]],est=s,recorded=good(n)))
for n in ('P6_cover','P7_cover'):
    case=n.split('_')[0]; a=int(case[1:]); hs=set(hull[case]); cl=[[l] for l in hull[case]]
    for nme,lits in cubes[a].items():   # dict keeps the cube-file order, as lane.py writes it
        assert hs<=set(lits); cl.append([-x for x in lits if x not in hs])
    plan.append(dict(name=n,kind='cover',orbit=n,members=[n],clauses=cl,est=float(good(n)[0]['solve_s']),recorded=good(n)))
plan.sort(key=lambda c:(c['kind']!='cover',c['est']))
json.dump(dict(commit=C,orbits=2296,closed_before=closed,cases=plan),open(W+'/plan.json','w'))
print('closed before',closed,'planned',len(plan),'estimated cloud hours',round(sum(c['est'] for c in plan)/3600,1))
