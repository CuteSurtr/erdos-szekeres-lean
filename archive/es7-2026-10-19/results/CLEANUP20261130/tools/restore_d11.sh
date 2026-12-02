#!/bin/bash
# restore_d11.sh ROOT [CUBE] (2 Dec 2026): after restore_env.sh ROOT, row D11 from Drive alone with the original folders hidden (bubblewrap, as restore_functional.sh): build OCT9LEAN20261201
# from the restored repository (compiled modules vs logs/build.tsv, controls); build the executable oct9 from the restored sources with the restored toolchain (SHA-256 vs data/oct9.sha256);
# restore formalize-20261201__d11lean; print the text of one cube with the restored executable (SHA-256 vs the restored ledger); check the restored proof with the restored cake_lpr.
set -euo pipefail
T=${1:?ROOT}; Q=${2:-w1_12_r12}; R=gdrive:erdos-szekeres-archive; cd $T; RES=$T/repo/archive/es7-2026-10-19/results; TC=$T/x/leanprover--lean4---v4.24.0; mkdir -p log
hide() { bwrap --ro-bind / / --dev /dev --proc /proc --tmpfs /home/jay/research/lean --tmpfs /home/jay/.elan --tmpfs /home/jay/research/sat --tmpfs /home/jay/.local --tmpfs /home/jay/research/data/formalize-20261201 --tmpfs /home/jay/research/data/formalize-20261122 --bind $T $T --tmpfs /tmp --chdir $T "$@"; }
say() { echo "$(date '+%F %T') $*" | tee -a log/d11.txt; }
# 1. the Lean record (same steps as rec() in restore_functional.sh)
hide env REPO=$T/repo TOOLCHAIN=$TC MATHLIB=$T/x/packages python3 -B $RES/THMA20261201/tools/build.py $T/olean-OCT9 Oct9.Main --src $RES/OCT9LEAN20261201/src --repo $T/repo --mathlib $T/x/packages --toolchain $TC -j 2 > log/build-OCT9.out 2>&1
say "OCT9LEAN20261201 $(python3 - $T/olean-OCT9/build.tsv $RES/OCT9LEAN20261201/logs/build.tsv <<'P'
import sys
def rd(p): return {f[0]: f for f in (l.rstrip('\n').split('\t') for l in open(p)) if len(f) == 6 and f[5] == '0'}
a, b = rd(sys.argv[1]), rd(sys.argv[2]); print('modules', len(a), 'recorded', len(b), 'missing', len(set(b) - set(a)), 'extra', len(set(a) - set(b)), 'source differs', sum(a[m][1] != b[m][1] for m in a if m in b), 'olean differs', sum(a[m][2] != b[m][2] for m in a if m in b))
P
)"
hide env REPO=$T/repo TOOLCHAIN=$TC MATHLIB=$T/x/packages bash -c "ulimit -v 14000000; $RES/OCT9LEAN20261201/controls/run.sh $T/olean-OCT9 $T/ctl-OCT9" > log/ctl-OCT9.txt 2>&1 || true
say "OCT9LEAN20261201 controls as expected $(grep -c AS_EXPECTED log/ctl-OCT9.txt) of $(grep -c 'expected=' log/ctl-OCT9.txt)"
# 2. the executable from the restored sources and toolchain
rm -rf $T/exe; mkdir -p $T/exe; cp -rL $RES/OCT9LEAN20261201/src/. $T/exe/
hide env PATH=$TC/bin:/usr/bin:/bin bash -c "cd $T/exe && lake build oct9" > log/exe-build.out 2>&1
E1=$(sha256sum $T/exe/.lake/build/bin/oct9 | cut -d' ' -f1); E0=$(cut -d' ' -f1 $RES/OCT9LEAN20261201/data/oct9.sha256 | head -1); say "executable $E1 recorded $E0 equal $([ "$E1" = "$E0" ] && echo yes || echo NO)"
# 3. the proof folder from Drive
n=formalize-20261201__d11lean; mkdir -p dl/$n; rclone copy --low-level-retries 50 $R/_manifests/$n.stream.sha256 dl/; rclone copy --low-level-retries 50 $R/_manifests/$n.jsonl dl/
rclone copy --low-level-retries 50 --transfers 3 $R/$n dl/$n
python3 - dl/$n.jsonl > log/$n.parts.sha256 <<'P'
import json, sys
P = {}
for l in open(sys.argv[1]):
    r = json.loads(l)
    if r.get('uploaded'): P[r['part']] = r
assert sorted(P) == list(range(len(P)))
for k in sorted(P): print(P[k]['sha256'] + '  ' + P[k]['file'])
P
[ "$(ls dl/$n | wc -l)" = "$(wc -l < log/$n.parts.sha256)" ]; (cd dl/$n && sha256sum -c --quiet $T/log/$n.parts.sha256)
(cd dl/$n && awk '{print $2}' $T/log/$n.parts.sha256 | xargs cat) | zstd -q -d -c | tar -xf - -C x
grep -E '^[0-9a-f]{64}  ' dl/$n.stream.sha256 > log/$n.files.sha256; (cd x && sha256sum -c --quiet $T/log/$n.files.sha256); say "$n parts $(wc -l < log/$n.parts.sha256) files $(wc -l < log/$n.files.sha256) all equal"
# 4. one cube: the restored executable prints the text, the restored proof, the restored cake_lpr
L=x/formalize-20261201/d11lean/run/results.jsonl; read lo hi r cs ls < <(python3 -c "import json,sys; d=[json.loads(l) for l in open('$L') if json.loads(l)['id']=='$Q'][0]; print(*d['args'], d['cnf_sha256'], d['lrat_sha256'])")
hide $T/exe/.lake/build/bin/oct9 $lo $hi $r > log/$Q.cnf; C=$(sha256sum log/$Q.cnf | cut -d' ' -f1)
zstd -dcq x/formalize-20261201/d11lean/run/out/$Q/proof.lrat.zst > log/$Q.lrat; P=$(sha256sum log/$Q.lrat | cut -d' ' -f1)
hide $T/x/env-20261201/bin/cake_lpr --CML_HEAP_SIZE=9000 --CML_STACK_SIZE=1000 $T/log/$Q.cnf $T/log/$Q.lrat > log/cake-$Q.out 2>&1 || true
say "cube $Q: text equal $([ "$C" = "$cs" ] && echo yes || echo NO), proof equal $([ "$P" = "$ls" ] && echo yes || echo NO), restored cake_lpr: $(grep -x 's VERIFIED UNSAT' log/cake-$Q.out || echo NOT ACCEPTED)"
rm -f log/$Q.cnf log/$Q.lrat
