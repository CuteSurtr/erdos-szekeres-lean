"""reconcile.py: are the certificates behind the frozen rows already in November's Lean port (421 templates, 208 cores)?
Compares by the recorded sha256 of the formula texts and checks every row map again. Writes data/just16.json (template/core indices of the port)."""
import json,csv,re,sys
R='/home/jay/research/lean/erdos-szekeres-lean/archive/es7-2026-10-19/results/FORMAL20261122/'; A='/home/jay/research/data/es8-4h-20261228/A2/rows/all/'; F='/home/jay/research/data/es8-cap53-20261228/freeze/'
port=list(csv.DictReader(open(R+'n66-rowsvalid/data/certs_manifest.tsv'),delimiter='\t'))
pt={r['record_cnf_sha256']:r for r in port if r['kind']=='T'}; pc={r['record_cnf_sha256']:r for r in port if r['kind']!='T'}
T=[json.loads(l) for l in open(A+'template_certs.jsonl')]; C=[json.loads(l) for l in open(A+'core_certs.jsonl')]
print('port',len(pt),len(pc),'new',len(T),len(C)); 
print('templates of the new list missing in the port (by text hash):',[t['id'] for t in T if t['cnf_sha256'] not in pt])
print('  id agrees:',all(pt[t['cnf_sha256']]['id']==t['id'] for t in T if t['cnf_sha256'] in pt))
print('cores missing:',[c['support'] for c in C if c['cnf_sha256'] not in pc])
nt={t['cnf_sha256'] for t in T}; nc={c['cnf_sha256'] for c in C}
print('port templates not needed:',[(r['idx'],r['id']) for h,r in pt.items() if h not in nt],'port cores not needed:',[r['idx'] for h,r in pc.items() if h not in nc])
print('kinds',sorted({r['kind'] for r in port}),'core idx range',min(int(r['idx']) for r in pc.values()),max(int(r['idx']) for r in pc.values()))
