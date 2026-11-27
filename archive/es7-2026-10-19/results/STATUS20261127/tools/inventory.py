#!/usr/bin/env python3
"""Inventory of ~/research/data for STATUS20261127.

Measures every entry with one `du` call (hard links are counted once, at their first entry in name order), finds the
records under archive/es7-2026-10-19/results that name it (git grep), and joins the hand-written data/notes.txt.

    python3 -I tools/inventory.py > data/inventory.tsv     # group totals go to stderr
"""
import collections
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = subprocess.run(['git', 'rev-parse', '--show-toplevel'], cwd=HERE, capture_output=True, text=True,
                      check=True).stdout.strip()
RESULTS = 'archive/es7-2026-10-19/results'
SELF = f':!{RESULTS}/STATUS20261127'
DATA = os.path.expanduser('~/research/data')

notes = {}
for line in open(os.path.join(HERE, '..', 'data', 'notes.txt')):
    if line.strip() and not line.startswith('#'):
        folder, group, off, what = (x.strip() for x in line.split('|', 3))
        notes[folder] = (group, off, what)

names = sorted(os.listdir(DATA))
missing = sorted(set(notes) - set(names))
assert not missing, f'notes name folders that are gone: {missing}'
du = subprocess.run(['du', '-s', '-B1M', '--time', '--time-style=+%F', '--', *names], cwd=DATA,
                    capture_output=True, text=True, check=True).stdout

rows, totals = [], collections.Counter()
for line in du.splitlines():
    mib, day, name = line.split('\t', 2)
    mib = int(mib)
    hits = subprocess.run(['git', 'grep', '-l', '-F', '-e', name, '--', RESULTS, SELF], cwd=REPO,
                          capture_output=True, text=True).stdout.split()
    recs = collections.Counter(h.split('/')[3] for h in hits)
    cited = ' '.join(f'{r}({n})' for r, n in recs.most_common(3))
    group, off, what = notes.get(name, ('small', 'none', ''))
    assert group != 'small' or mib < 100, f'{name}: {mib} MiB but no line in notes.txt'
    rows.append((mib, day, name, group, off, cited, what))
    totals[group] += mib
assert len(rows) == len(names), 'du skipped an entry'

print('GiB\tnewest_change\tfolder\tgroup\toff_site\tcited_by (record(files), top 3)\twhat')
for mib, day, name, group, off, cited, what in sorted(rows, key=lambda r: (-r[0], r[2])):
    print(f'{mib / 1024:.1f}\t{day}\t{name}\t{group}\t{off}\t{cited}\t{what}')
for group, mib in totals.most_common():
    print(f'{group}\t{mib / 1024:.1f} GiB', file=sys.stderr)
print(f'total\t{sum(totals.values()) / 1024:.1f} GiB in {len(rows)} entries', file=sys.stderr)
