#!/bin/bash
# restore_env.sh (1 Dec 2026): functional restore test from Drive alone into a new folder (default ~/research/data/restore-test-20261201).
# 1. the four environment folders (env-20261201, the Lean toolchain, cake_lpr, the Lake packages) and the newest _sources copy are downloaded and every part and
#    every unpacked file is compared with the hashes kept on Drive; 2. the repository is cloned from the bundle and the _sources overlay (diff and untracked
#    records) is applied; 3. nothing of the original paths is used for the checks of step 4: the tree is built with the restored toolchain, packages and repository.
set -euo pipefail
R=gdrive:erdos-szekeres-archive; ROOT=${1:-/home/jay/research/data/restore-test-20261201}; mkdir -p $ROOT/dl $ROOT/x $ROOT/log; cd $ROOT
one() { # NAME: download, compare, unpack into x/
  local n=$1; [ -e log/$n.ok ] && return 0
  mkdir -p dl/$n; rclone copy --low-level-retries 50 $R/_manifests/$n.stream.sha256 dl/ ; rclone copy --low-level-retries 50 $R/_manifests/$n.jsonl dl/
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
  [ "$(ls dl/$n | wc -l)" = "$(wc -l < log/$n.parts.sha256)" ]; (cd dl/$n && sha256sum -c --quiet $ROOT/log/$n.parts.sha256)
  (cd dl/$n && awk '{print $2}' $ROOT/log/$n.parts.sha256 | xargs cat) | zstd -q -d -c | tar -xf - -C x
  grep -E '^[0-9a-f]{64}  ' dl/$n.stream.sha256 > log/$n.files.sha256; (cd x && sha256sum -c --quiet $ROOT/log/$n.files.sha256)
  echo "$(date '+%F %T') $n parts $(wc -l < log/$n.parts.sha256) files $(wc -l < log/$n.files.sha256) all equal" | tee -a log/summary.txt; touch log/$n.ok
}
for n in env-20261201 leanprover--lean4---v4.24.0 cake_lpr packages; do one $n; done
# the newest bundle folder (env-* or bundle-*) and the newest _sources copy that was made on the same commit
B=$(rclone lsf --dirs-only $R | tr -d / | grep -E '^(env|bundle)-[0-9]+' | sort -t- -k2 | tail -1); one $B; BUN=$(ls $ROOT/x/$B/*.bundle | head -1)
if [ ! -e log/sources.ok ]; then
  (cd x/env-20261201/bin && sha256sum -c --quiet ../bin.sha256); [ -e repo ] || git clone -q --branch main $BUN repo; H=$(git -C repo rev-parse HEAD); T=""
  for t in $(rclone lsf --dirs-only $R/_sources | tr -d / | sort -r); do [ "$(rclone cat $R/_sources/$t/git-head.txt)" = "$H" ] && { T=$t; break; }; done
  if [ -n "$T" ]; then
    rclone copy --low-level-retries 50 $R/_sources/$T dl/_sources-$T; (cd dl/_sources-$T && sha256sum -c --quiet SHA256SUMS); echo "$(date '+%F %T') _sources/$T equal" | tee -a log/summary.txt
    cd repo; [ -s ../dl/_sources-$T/repo-diff.patch ] && git apply --index ../dl/_sources-$T/repo-diff.patch; zstd -dc ../dl/_sources-$T/repo-untracked.tar.zst | tar -xf -; cd ..
  fi
  mkdir -p repo/.lake && ln -sfn $ROOT/x/packages repo/.lake/packages; echo "$(date '+%F %T') repository cloned from $B (HEAD $H), overlay ${T:-none (no _sources copy of this commit)}" | tee -a log/summary.txt; touch log/sources.ok; fi
