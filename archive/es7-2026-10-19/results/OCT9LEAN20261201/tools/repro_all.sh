#!/bin/bash
# repro_all.sh RECORD...: run the "Reproduce" block of each record's README from the repository root into EMPTY directories under this folder (only the
# output paths and -j are changed), then compare source and olean hashes with the record's logs/build.tsv. One line per record in summary.tsv.
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
W=/home/jay/research/data/formalize-20261201/repro6; REPO=/home/jay/research/lean/erdos-szekeres-lean; RES=$REPO/archive/es7-2026-10-19/results
for r in "$@"; do
  D=$W/$r; [ -e $D ] && { echo "$r: $D exists, skipped" >> $W/summary.tsv; continue; }
  mkdir -p $D; { echo 'set -e'; sed -n '/^```bash/,/^```/p' $RES/$r/README.md | grep -v '^```' | sed -E "s#/tmp/[a-z0-9]+-olean#$D/olean#g; s#/tmp/[a-z0-9]+-ctl#$D/ctl#g; s#(build\.py .*--src [^ ]+)( -j [0-9]+)?#\1 -j 2#"; } > $D/block.sh
  t=$(date +%s); ( cd $REPO && bash $D/block.sh ) > $D/block.out 2>&1; rc=$?
  python3 - "$D" "$RES/$r" "$r" "$rc" $(( $(date +%s) - t )) >> $W/summary.tsv <<'P'
import sys
D, R, r, rc, sec = sys.argv[1:]
def load(p):
    d = {}
    for l in open(p):
        f = l.rstrip('\n').split('\t')
        if len(f) == 6 and f[5] == '0': d[f[0]] = (f[1], f[2])
    return d
new, old = load(D + '/olean/build.tsv'), load(R + '/logs/build.tsv')
ctl = [l for l in open(D + '/block.out') if 'expected=' in l]
print(r, 'rc', rc, 'modules', len(new), 'recorded', len(old), 'missing', len(set(old) - set(new)), 'extra', len(set(new) - set(old)),
      'source_differs', sum(new[m][0] != old[m][0] for m in new if m in old), 'olean_differs', sum(new[m][1] != old[m][1] for m in new if m in old),
      'controls', sum('AS_EXPECTED' in l for l in ctl), 'of', len(ctl), 'seconds', sec, sep='\t', flush=True)
P
done
echo "finished $(date '+%F %T')" >> $W/summary.tsv
