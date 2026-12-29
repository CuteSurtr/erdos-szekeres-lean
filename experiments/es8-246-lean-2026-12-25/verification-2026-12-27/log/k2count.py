"""k2count.py: own count of the run with Lean 4.33.1, from the raw outputs and the export, without k2.py. Declaration number and name must agree with the file; plans must be a partition; every part ended with ACCEPTED."""
import os,re,collections
V='/home/jay/research/data/verify246-20261227/kernel2/'; N=[None]; decl=[]
def name(i):
    r=[]
    while i: p,s=N[i]; r.append(bytes.fromhex(s[1:]).decode() if s[0]=='x' else str(int(s[1:],16))); i=p
    return '.'.join(r[::-1])
for l in open(V+'full.txt'):
    if l[:2]=='N ': _,p,s=l.split(); N.append((int(p),s))
    elif l[0]=='D': p=l.split(); decl.append((p[0],int(p[2] if p[0]=='DI' else p[1])))
got=collections.Counter(); ms={}; badname=0; ref=0; plans=collections.Counter(); logs=0; ax=collections.Counter(); strip=lambda s:s.replace('«','').replace('»','')
for f in os.listdir(V+'run'):
    if re.fullmatch(r'\d+\.out',f):
        for l in open(V+'run/'+f):
            if l.startswith('REFUSED'): ref+=1; continue
            a,b,c=l.rstrip('\n').split(' ',2); a=int(a); got[a]+=1; ms[a]=int(b); badname+=strip(c)!=name(decl[a][1])
    elif re.fullmatch(r'\d+\.plan',f): plans.update(int(x) for x in open(V+'run/'+f))
    elif re.fullmatch(r'\d+\.log',f):
        t=open(V+'run/'+f).read(); m=re.search(r'^ACCEPTED root TwoCase\.Split\.esNumber_eight_le_246_of_texts by Lean 4\.33\.1 .* refused 0 .* recursors equal 197 of 197 false theorem refused true lines 6470018 ',t,re.M); logs+=bool(m) and 'DIFFERS' not in t; ax.update(re.findall(r'^AXIOM (\S+)',t,re.M))
n=len(decl); full=set(range(n))
print('declarations in the file',n,collections.Counter(k for k,_ in decl)); print('checked numbers',len(got),'once each',set(got.values())=={1},'equal to all',set(got)==full,'| planned: partition',set(plans)==full and set(plans.values())=={1},'| names that do not fit',badname,'| refused',ref,'| parts accepted',logs,'| axioms',dict(ax))
print('last declaration',name(decl[-1][1]),'checked',n-1 in got); print('total seconds',sum(ms.values())//1000,'slowest',[(name(decl[a][1]),ms[a]) for a in sorted(ms,key=lambda a:-ms[a])[:8]])
print('K2COUNT','OK' if set(got)==full==set(plans) and set(got.values())=={1}==set(plans.values()) and not badname and not ref and logs==36 and set(ax)=={'propext','Quot.sound','Classical.choice'} else 'NOT OK')
