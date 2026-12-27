"""mkq.py: joins printed/*.tsv (texts printed by the fresh build, by index in the lists of the theorem) with the public tables. Every index must have a text whose SHA-256 stands in the
public table of its family, and every table row must be hit. Writes q/<queue> for check.py (one line per DIFFERENT text) and coverage.tsv (one line per entry of the theorem)."""
import glob,os,collections,re,csv,sys
V='/home/jay/research/data/verify246-20261227'; S='/home/jay/research/data/es8-campaign-20261223/scratch/'
FAM={'l13row':('N857 row',4035),'l13cube':('N857 cube',416),'n66cube':('N66 cube',105),'n66tmpl':('N66 row',421),'n66core':('N66 row',208),'five':('248 five rows*',272),'small':('*',52),'mid':('246 mid',408)}
tab=collections.defaultdict(list); big={}
for l in open(V+'/proofs.tsv'):
    f=l.rstrip('\n').split('\t'); g='N66 row' if f[0]=='N66 row' else 'five' if f[0].startswith('248 five') else 'small' if f[0] in('248 label','248 lock','247 ends') else f[0]; tab[g,f[2]].append(f)
for r in csv.DictReader(open('/home/jay/research/data/es8-publish-20261225/recheck/recheck478.tsv'),delimiter='\t'): big[r['cnf_sha256']]=int(r['lrat_bytes'])
for p in glob.glob(S+'W4-23/runM1h2*/ledger.txt'):
    for l in open(p):
        if l.startswith('OK '): big[re.search(r'full (\w{64})',l)[1]]=int(re.search(r' lrat (\d+) zst',l)[1])
seen=collections.defaultdict(set); hit=set(); out=[]; q={}
for p in sorted(glob.glob(V+'/printed/*.tsv')):
    for l in open(p):
        fam,i,h,b,f=l.rstrip('\n').split('\t'); assert i not in seen[fam],(fam,i); seen[fam].add(i); g=fam if fam in('five','small') else FAM[fam][0]
        rows=tab.get((g,h)); assert rows,('NOT IN THE PUBLIC TABLE',fam,i,h)
        if fam in('small','five','mid'): assert any(r[1]==i for r in rows),('name',fam,i)
        hit|={(g,h)}; out.append((fam,i,h,b,rows[0][3],rows[0][1])); r=rows[0]
        k='rows' if fam in('l13row','n66tmpl','n66core','small') else fam; size=big.get(h,int(r[5])*3); q.setdefault(k,{})[h]=(size,h[:16],fam,i,f,h,r[4],r[3],2500 if fam=='mid' else 4000 if size>3e8 else 2500 if size>3e7 else 1200)
part='partial' in sys.argv
for f,(g,n) in FAM.items():
    if part: print(f,len(seen[f]),'of',n)
    else: assert len(seen[f])==n,(f,len(seen[f]),n)
if not part: assert set(tab)==hit and sum(len(tab[x]) for x in hit)==5917 and len(out)==5917 and len({o[2] for o in out})==5910 and all(len({r[3] for r in v})==1 for v in tab.values()); print('COVERAGE OK: 5917 entries, 5910 different texts, every printed text is in the public table of its family, every table row is hit')
os.makedirs(V+'/q',exist_ok=True)
for k,d in q.items(): open(f'{V}/q/{k}.new','w').write(''.join('\t'.join(map(str,x[1:]))+'\n' for x in sorted(d.values(),reverse=True))); os.rename(f'{V}/q/{k}.new',f'{V}/q/{k}'); print(k,len(d),'proof bytes (unpacked, estimate)',round(sum(x[0] for x in d.values())/1e9,1),'GB')
open(V+'/coverage.tsv','w').write(''.join('\t'.join(o)+'\n' for o in out))
