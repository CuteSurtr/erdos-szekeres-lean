#!/bin/bash
# restore_functional.sh (1 Dec 2026): after restore_env.sh: rebuild records from the restored tree with the original folders hidden (bubblewrap: the repository, ~/.elan, the checkers
# and ~/.local are empty inside), and compare the SHA-256 of every compiled module with the record's logs/build.tsv; run the record's controls; restore one proof folder and check a proof.
set -euo pipefail
T=${1:-/home/jay/research/data/restore-test-20261201}; R=gdrive:erdos-szekeres-archive; cd $T; RES=$T/repo/archive/es7-2026-10-19/results; TC=$T/x/leanprover--lean4---v4.24.0
hide() { bwrap --ro-bind / / --dev /dev --proc /proc --tmpfs /home/jay/research/lean --tmpfs /home/jay/.elan --tmpfs /home/jay/research/sat --tmpfs /home/jay/.local --tmpfs /home/jay/research/data/formalize-20261201 --tmpfs /home/jay/research/data/formalize-20261122 --bind $T $T --tmpfs /tmp --chdir $T "$@"; }
rec() { # RECORD MODULE CONTROLS(1/0); finished records are skipped
  grep -q "$1 controls as expected" log/functional.txt 2>/dev/null && return 0
  hide env REPO=$T/repo TOOLCHAIN=$TC MATHLIB=$T/x/packages python3 -B $RES/THMA20261201/tools/build.py $T/olean-$1 $2 --src $RES/$1/src --repo $T/repo --mathlib $T/x/packages --toolchain $TC -j ${J:-2} > log/build-$1.out 2>&1
  python3 - $T/olean-$1/build.tsv $RES/$1/logs/build.tsv $1 <<'P' | tee -a log/functional.txt
import sys, time
def rd(p): return {f[0]: f for f in (l.rstrip('\n').split('\t') for l in open(p)) if len(f) == 6 and f[5] == '0'}
a, b = rd(sys.argv[1]), rd(sys.argv[2]); print(time.strftime('%F %T'), sys.argv[3], 'modules', len(a), 'recorded', len(b), 'missing', len(set(b) - set(a)), 'extra', len(set(a) - set(b)), 'source differs', sum(a[m][1] != b[m][1] for m in a if m in b), 'olean differs', sum(a[m][2] != b[m][2] for m in a if m in b))
P
  if [ $3 = 1 ]; then hide env REPO=$T/repo TOOLCHAIN=$TC MATHLIB=$T/x/packages bash -c "ulimit -v 14000000; $RES/$1/controls/run.sh $T/olean-$1 $T/ctl-$1" | tee log/ctl-$1.txt; echo "$(date '+%F %T') $1 controls as expected $(grep -c AS_EXPECTED log/ctl-$1.txt) of $(wc -l < log/ctl-$1.txt)" | tee -a log/functional.txt; fi
}
rec CATALANLEAN20261201 CatalanSets.Theorem 1
rec ROWC7LEAN20261201 RowC7.Main 1
# a proof folder from Drive, the formula and the proof of row C5, checked with the restored checkers
n=formalize-20261122__fourfold; mkdir -p dl/$n; rclone copy --low-level-retries 50 $R/_manifests/$n.stream.sha256 dl/; rclone copy --low-level-retries 50 $R/_manifests/$n.jsonl dl/
rclone copy --low-level-retries 50 --transfers 3 $R/$n dl/$n
python3 - dl/$n.jsonl > log/$n.parts.sha256 <<'P'
import json, sys
P = {}
for l in open(sys.argv[1]):
    r = json.loads(l)
    if r.get('uploaded'): P[r['part']] = r
for k in sorted(P): print(P[k]['sha256'] + '  ' + P[k]['file'])
P
(cd dl/$n && sha256sum -c --quiet $T/log/$n.parts.sha256 && awk '{print $2}' $T/log/$n.parts.sha256 | xargs cat) | zstd -q -d -c | tar -xf - -C x
grep -E '^[0-9a-f]{64}  ' dl/$n.stream.sha256 > log/$n.files.sha256; (cd x && sha256sum -c --quiet $T/log/$n.files.sha256); echo "$(date '+%F %T') $n files $(wc -l < log/$n.files.sha256) all equal" | tee -a log/functional.txt
F=$(find x -path '*fourfold*' -name 'cut478.cnf' | head -1); P=$(find x -path '*fourfold*' -name 'cut478.lrat.zst' | head -1); zstd -dcq $P > log/cut478.lrat
hide $T/x/env-20261201/bin/cake_lpr --CML_HEAP_SIZE=4000 --CML_STACK_SIZE=1000 $T/$F $T/log/cut478.lrat > log/cake.out 2>&1 || true
echo "$(date '+%F %T') restored cake_lpr on the restored proof of row C5 ($(sha256sum $F | cut -c1-8), $(sha256sum $P | cut -c1-8)): $(grep -x 's VERIFIED UNSAT' log/cake.out || echo NOT ACCEPTED)" | tee -a log/functional.txt
