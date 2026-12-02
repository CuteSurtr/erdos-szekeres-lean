#!/usr/bin/env python3
"""fill_readme.py: write README.md of CLEANUP20261130 from cleanup/README_template.md and data/folders.tsv."""
import csv, os
W = os.path.expanduser('~/research/data/drive-archive-20261130'); REC = os.path.expanduser('~/research/lean/erdos-szekeres-lean/archive/es7-2026-10-19/results/CLEANUP20261130')
rows = list(csv.DictReader(open(REC + '/data/folders.tsv'), delimiter='\t')); tot = sum(int(r['archive_bytes']) for r in rows)
desc = {
 'n66-resolve-20261125': ('120.00', '105 LRAT proofs of the N66 level-15 cubes (zstd), with their logs and run table', 'cake_lpr 105/105 (26 Nov) and `lrats` 105/105 (30 Nov)', 'the only local copy of the proofs. Re-solve: 36.5 h CaDiCaL + 4.9 h cake_lpr single-thread. The formulas are in `n66-20261113` (kept)'),
 'resolve-queue-20261126': ('40.36', '96 LRAT proofs of row D1 (zstd), run tables', 'cake_lpr 96/96 (26 Nov) and `lrats` 96/96 (30 Nov)', 'the only local copy of the proofs. Re-solve: 17.1 h + 1.2 h, byte-identical on record. The formulas are in `c6upper-replay-20261106` and `c6upper-noty12-20261106` (kept)'),
 'resolve-sym-20261125': ('1.78', '3 LRAT proofs of C4, C5 and D2, their regenerated CNFs, logs', 'cake_lpr 3/3 (25 Nov) and `lrats` 3/3 (30 Nov)', 'the only local copy of the proofs. Re-solve: about 11 min CaDiCaL + 2 min cake_lpr'),
}
out = ['| folder | GiB on disk | contents | accepted by | what is lost locally if it is deleted |', '|---|---|---|---|---|']
for r in rows:
    if r['proposal'] in ('proposed', 'deleted'):
        assert r['audit'] == 'OK' and r['read_back'] == 'OK', r['folder']
        g, c, a, l = desc[r['folder']]; out.append(f"| `{r['folder']}` | {g} | {c} | {a} | {l} |")
t = open(W + '/cleanup/README_template_v4.md').read().replace('@FOLDERS@', str(len(rows))).replace('@BYTES@', f'{tot:,}').replace('@PROPOSED@', '\n'.join(out))
assert '@' not in t.replace('erdos-szekeres', ''), [x for x in t.split() if '@' in x]
open(REC + '/README.md', 'w').write(t); print('written', len(t), 'characters')
