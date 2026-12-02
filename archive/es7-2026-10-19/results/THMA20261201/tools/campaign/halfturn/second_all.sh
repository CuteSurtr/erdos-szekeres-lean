#!/bin/bash
# second_all.sh P: second checks of the half-turn and threefold campaigns and of the fivefold text (P workers)
P=${1:-1}
HT=/home/jay/research/data/formalize-20261122/halfturn
python3 - <<'PY' > $HT/run/check2_list.txt
import json, os, re
HT='/home/jay/research/data/formalize-20261122/halfturn'; T3='/home/jay/research/data/formalize-20261122/threefold'
for W, exe, f in ((HT, 'bin/ht34_final', 'results.jsonl'), (T3, 'bin/tri33_final', 'results.jsonl'), (T3, 'bin/five35_final', 'results_five.jsonl')):
    if not os.path.exists(f'{W}/run/{f}'): continue
    for l in open(f'{W}/run/{f}'):
        r = json.loads(re.sub(r':\.(\d)', r':0.\1', l))
        if r.get('verdict') == 's VERIFIED UNSAT' and not os.path.exists(f"{W}/run/check2/{r['tag']}"):
            print(W, f'{W}/{exe}', r['tag'], r['args'])
PY
wc -l < $HT/run/check2_list.txt
xargs -a $HT/run/check2_list.txt -P $P -L 1 $HT/tools/second.py
