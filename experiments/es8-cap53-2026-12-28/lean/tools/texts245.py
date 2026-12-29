#!/usr/bin/env python3
"""texts245.py: writes ES245_TEXTS.tsv: which of the 5,917 entries of the public 246 check the conditional theorem for 245 still uses."""
import csv, collections
V, L = '/home/jay/research/data/verify246-20261227/', '/home/jay/research/data/es8-cap53-20261228/lean/'
HYP = {'n66cube': 'c', 'n66tmpl': 'r', 'n66core': 'rc', 'l13cube': 'hc', 'l13row': 'hr', 'five': 'h4 h5', 'mid': 'd27', 'small': ''}
SM = {'label_k2_m13': 'k2', 'label_k3_m17': 'k3', 'label_k4_m20': 'k4', 'label_k5_m22': 'k5', 'lockText': 'l5', 'll': 'll', 'ml': 'ml', 'l4m2': 'l4m2', 'l3m3': 'l3m3'}
cov = [r for r in csv.reader(open(V + 'coverage.tsv'), delimiter='\t')]
res = {(r['list'], r['index']): r for r in csv.DictReader(open(V + 'RESULT.tsv'), delimiter='\t')}
mine = {r['text_sha256']: (r['kind'], int(r['index'])) for r in csv.DictReader(open(L + 'ROWS629.tsv'), delimiter='\t')}
n, h, left = collections.Counter(), collections.defaultdict(set), set()
with open(L + 'ES245_TEXTS.tsv', 'w') as o:
    o.write('list\tindex\thypothesis_of_246\tstatus_for_245\ttext_sha256\tverdict_of_the_246_check\n')
    for fam, i, sha, *_ in cov:
        hyp = HYP[fam] or SM.get(i, 'v' + i)
        if fam in ('n66tmpl', 'n66core'):
            k = mine[sha]; left.add(k)
            if k == ('Tsub', 208): hyp = 'r208'
        st = 'FALLS AWAY' if fam == 'n66cube' else 'stays'
        r = res[fam, i]; assert r['text_sha256'] == sha
        o.write(f'{fam}\t{i}\t{hyp}\t{st}\t{sha}\t{r["cake_lpr"]}\n'); n[fam, hyp if fam != 'small' else 'k2..k5, l5, ll, ml, l4m2, l3m3, 43 x v..', st, r['cake_lpr']] += 1; h[st].add(sha)
        if fam == 'n66cube': assert hyp == 'c'
for k, v in sorted(n.items()): print(*k, v, sep='\t')
for s in h: print(s, 'entries', sum(v for k, v in n.items() if k[2] == s), 'different texts', len(h[s]))
print('texts in both groups', len(h['stays'] & h['FALLS AWAY']), '; rows of ROWS629.tsv not used', sorted(set(mine.values()) - left))
