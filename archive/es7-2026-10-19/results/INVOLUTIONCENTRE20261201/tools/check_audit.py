#!/usr/bin/env python3
"""check_audit.py AUDIT.lean AUDIT.log : every "#print axioms" of the file has one answer in the log, and every answer lists
only propext, Classical.choice and Quot.sound."""
import re, sys
src, log = open(sys.argv[1], encoding='utf8').read(), open(sys.argv[2], encoding='utf8').read()
want = re.findall(r'^#print axioms (\S+)$', src, re.M)
flat = re.sub(r'\n\s+', ' ', log)
got = re.findall(r"^'([^']+)' (depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$", flat, re.M)
allowed = {'propext', 'Classical.choice', 'Quot.sound'}
bad = 0
if len(got) != len(want):
    print('number of answers', len(got), 'expected', len(want)); bad = 1
for w, (g, _, ax) in zip(want, got):
    if g != w and not g.endswith('.' + w):
        print('mismatch', w, g); bad = 1
    s = {a.strip() for a in ax.split(',') if a.strip()}
    if not s <= allowed:
        print('axioms of', g, s); bad = 1
if 'sorry' in log or 'error' in log:
    print('sorry or error in the log'); bad = 1
print('audit:', len(got), 'declarations,', 'FAILED' if bad else 'only propext, Classical.choice, Quot.sound')
sys.exit(bad)
