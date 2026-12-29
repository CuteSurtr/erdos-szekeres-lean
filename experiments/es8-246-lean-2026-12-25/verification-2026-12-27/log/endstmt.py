"""endstmt.py: read kernel2/full.txt with plain Python (no Lean) and print the end statement, its hypotheses and the definitions of its own words. Checks: 61 hypotheses, axioms, the last declaration is the root."""
import re,sys
F='/home/jay/research/data/verify246-20261227/kernel2/full.txt'; ROOT='TwoCase.Split.esNumber_eight_le_246_of_texts'
N=[None];U=[('0',)];X=[];D={};last=None;ax=[];kinds={}
for l in open(F):
    l=l.rstrip('\n'); k=l[:2]
    if k=='N ': _,p,s=l.split(' '); N.append((int(p),s))
    elif k[0]=='U': U.append(tuple(l.split(' ')))
    elif k[0]=='E': X.append(l)
    else:
        p=l.split(' '); kinds[k]=kinds.get(k,0)+1
        def cst(i): n=int(p[i]); u=int(p[i+1]); return n,int(p[i+2+u]),i+3+u
        if k=='DI':
            i=2
            for _ in range(int(p[1])):
                n,t,i=cst(i); np_,nk=int(p[i]),int(p[i+1]); i+=2; ks=[]
                for _ in range(nk): a,b,i=cst(i); ks.append((a,b)); D[a]=('ctor',b,None,None)
                D[n]=('inductive',t,ks,np_); last=n
        else: n,t,i=cst(1); D[n]=(k,t,int(p[i]) if k in('DD','DT','DO') else None,None); last=n; ax+=[n] if k=='DA' else []
def name(i):
    r=[]
    while i: p,s=N[i]; r.append(bytes.fromhex(s[1:]).decode() if s[0]=='x' else str(int(s[1:],16))); i=p
    return '.'.join(r[::-1])
ID={name(n):n for n in D}
def show(e,c=()):
    p=X[e].split(' '); k=p[0]
    if k=='EV': i=int(p[1]); return c[i] if i<len(c) else f'#{i}'
    if k=='ES': return 'Prop' if p[1]=='0' else 'Type*'
    if k=='EC': return name(int(p[1]))
    if k=='EN': return str(int(p[1],16))
    if k=='ET': return repr(bytes.fromhex(p[1][1:]).decode())
    if k=='EJ': return f'{at(int(p[3]),c)}.{p[2]}'
    if k=='EA':
        a=[]
        while X[e][:2]=='EA': _,f,x=X[e].split(' '); a.append(int(x)); e=int(f)
        a=a[::-1]; h=show(e,c)
        if h=='OfNat.ofNat': return at(a[1],c)
        return ' '.join([at(e,c)]+[at(x,c) for x in a])
    n=name(int(p[2])); v=n
    while v in c: v+="'"
    if k=='EL': return f'fun {v} : {show(int(p[3]),c)} => {show(int(p[4]),(v,)+c)}'
    if k=='EP': return f'({v} : {show(int(p[3]),c)}) -> {show(int(p[4]),(v,)+c)}'
    return f'let {v} := {show(int(p[4]),c)}; {show(int(p[5]),(v,)+c)}'
def at(e,c): return f'({show(e,c)})' if X[e][:2] in('EA','EL','EP','EZ') and show(e,c)[:1]!='(' else show(e,c)
def consts(e):
    s=set();seen=set();st=[e]
    while st:
        x=st.pop()
        if x in seen: continue
        seen.add(x); p=X[x].split(' ')
        if p[0]=='EC': s.add(int(p[1]))
        elif p[0]=='EA': st+=[int(p[1]),int(p[2])]
        elif p[0] in('EL','EP'): st+=[int(p[3]),int(p[4])]
        elif p[0]=='EZ': st+=[int(p[3]),int(p[4]),int(p[5])]
        elif p[0]=='EJ': st.append(int(p[3]))
    return s
r=ID[ROOT]; assert last==r and D[r][0]=='DT'; e=D[r][1]; c=(); n=0
print('FILE names',len(N),'expressions',len(X),'constants',len(D),'kinds',kinds); print('AXIOMS',[f'{name(a)} : {show(D[a][1])}' for a in ax])
while X[e][:2]=='EP': p=X[e].split(' '); v=name(int(p[2])); n+=1; print(f'HYP {n} {v} : {show(int(p[3]),c)}'); c=(v,)+c; e=int(p[4])
print('HYPOTHESES',n); print('CONCLUSION',show(e,c)); assert n==61
print('--- definitions of the words in the conclusion and of TextUnsat, unfolded down to the library')
todo=['ErdosSzekeres.esNumber','N857Enc.TextUnsat']; seen=set()
while todo:
    w=todo.pop(0)
    if w in seen or w not in ID: continue
    seen.add(w); k,t,v,_=D[ID[w]]; print(f'{k} {w} : {show(t)}'+(f' := {show(v)}' if k=='DD' else '')); s=consts(t)|(consts(v) if k=='DD' else set())
    todo+=[x for x in sorted(name(y) for y in s) if re.match(r'(ErdosSzekeres|N857|EncB|Convex|ES)',x)]
