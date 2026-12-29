"""cover53.py: final count. A cube counts only if (1) its folder has the exact line 's VERIFIED UNSAT' of cake_lpr for the trim.cnf that the clause checks saw, last line CERT_OK; (2) stored files have the recorded hashes (option --hash);
(3) the clause checks passed: subset of the frozen text and chk.py with the frozen rows. Cubes come from three places: this campaign (work/), the pilot (gate/pilot*), the 8 symmetry cubes (gate/up). Prints COMPLETE only if all 609 count."""
import sys,os,json,re,hashlib,subprocess
C='/home/jay/research/data/es8-cap53-20261228/'; F=C+'freeze/'; O='/home/jay/research/data/es8-4h-20261228/'; H='--hash' in sys.argv; sys.path.insert(0,F+'chk/A2'); sys.dont_write_bytecode=True; import cover
X=[l.rstrip('\n').split('\t') for l in open(F+'cubes.tsv')]; lit={i:[tuple(map(int,z.split(':'))) for z in c.split(',')] for _,i,c in X}; ok,why=cover.exact(list(lit.values())); rows=hashlib.sha256(open(F+'rows_ok.json','rb').read()).hexdigest()
good=lambda r:r.get('certified') is True and r.get('level')==16 and r.get('rows_file_sha256')==rows and str(r.get('cake_lpr')).endswith('s VERIFIED UNSAT') and len(dict(r['cube']))==len(r['cube'])
sha=lambda p:subprocess.run(['sha256sum',p],capture_output=True,text=True,check=True).stdout[:64]
def cert(d,chk,i):
    t=open(d+'cert.txt').read().rstrip('\n').split('\n'); k=json.load(open(chk)); m=[re.match(r's VERIFIED UNSAT \| trim.cnf (\w+) \| canon.lrat (\w+) \d+ bytes \| proof.rp (\w+) (\d+) bytes$',l) for l in t]; m=[x for x in m if x]
    if t[-1]!='CERT_OK' or len(m)!=1 or not good(k) or k['trim_cnf_sha256']!=m[0][1] or [tuple(x) for x in k['cube']]!=lit[i]: return None
    z=[os.path.exists(d+f) and os.path.getsize(d+f) for f in ('proof.rp','trim.cnf.zst')]
    if z[0]!=int(m[0][4]) or not z[1]: return None
    if H and (sha(d+'proof.rp')!=m[0][3] or hashlib.sha256(subprocess.run(['zstd','-qdc',d+'trim.cnf.zst'],capture_output=True,check=True).stdout).hexdigest()!=m[0][1]): return None
    return m[0][1]
R={}; sub={l.split()[0] for l in open(C+'gate/pilot_subset.txt') if 'foreign 0 SUBSET_OK' in l}
for l in open(C+'gate/pilot_cert.txt'):
    d,i=l.split(); s=cert(O+f'work/{d}/',C+f'gate/pilot/{d}.json',i) if d in sub else None
    if s: R[i]=('pilot',s)
for i in os.listdir(C+'gate/up'):
    f=C+f'gate/up/{i}/'; U=subprocess.run([F+'tool/units.sh',i],capture_output=True,text=True).stdout.split(); a=subprocess.run([F+'tool/sets','sub',F+'geometry.srt',F+'tail_L16.txt',f+'trim.cnf']+U,capture_output=True,text=True).stdout; b=subprocess.run([F+'tool/cake_lpr','--CML_HEAP_SIZE=300','--CML_STACK_SIZE=200',f+'trim.cnf',f+'trim.lrat'],capture_output=True,text=True).stdout.split('\n')
    if 'foreign 0 SUBSET_OK' in a and 's VERIFIED UNSAT' in b: R[i]=('symmetry',sha(f+'trim.cnf'))
bad=[]
for i in lit:
    d=C+f'work/{i}/'
    if os.path.exists(d+'done.json'):
        s=cert(d,d+'chk.json',i) if re.search(r'geometry \d+ tail \d+ units \d+ foreign 0 SUBSET_OK$',open(d+'cert.txt').read(),re.M) else None
        if s and json.load(open(d+'done.json'))['trim_cnf_sha256']==s: R[i]=('campaign',s)
        else: bad.append(i)
n={k:sum(v[0]==k for v in R.values()) for k in ('pilot','symmetry','campaign')}; print('partition of all selections exact:',ok,why,'| cubes that count',len(R),'of',len(lit),n,'| marked done but refused:',bad)
full=ok and len(R)==len(lit)==609 and not bad; print('COMPLETE: every cube has a certificate' if full else 'NOT COMPLETE: no statement about 53'); json.dump({i:R[i] for i in lit if i in R},open(C+'cover53.json','w'),indent=0); sys.exit(0 if full else 1)
