#!/bin/bash
# restore_test.sh FOLDER: restore one folder from Drive alone (rclone, sha256sum, zstd, tar) into restore/NAME.full and check it:
# 1. every downloaded part has the SHA-256 of the part list kept on Drive; 2. every unpacked file has the SHA-256 of the manifest
# kept on Drive (hard links are the same inode, symbolic links have the same target); 3. the list of names equals the manifest;
# 4. diff -r against the folder on this disk reports nothing.
set -euo pipefail
W=/home/jay/research/data/drive-archive-20261130; R=gdrive:erdos-szekeres-archive; B=/home/jay/research/data; n=${1//\//__}
D=$W/restore/$n.full; [ -e "$D" ] && { echo "$D exists"; exit 2; }
mkdir -p "$D/parts" "$D/tree" "$D/meta"; t0=$(date +%s)
rclone copy --low-level-retries 50 $R/_manifests/$n.stream.sha256 "$D/meta/"
rclone copy --low-level-retries 50 $R/_manifests/$n.jsonl "$D/meta/"
rclone copy --low-level-retries 50 --transfers 3 $R/$n "$D/parts"
python3 - "$D/meta/$n.jsonl" > "$D/meta/parts.sha256" <<'P'
import json, sys
P = {}
for l in open(sys.argv[1]):
    r = json.loads(l)
    if r['uploaded']: P[r['part']] = r
assert sorted(P) == list(range(len(P)))
for k in sorted(P): print(P[k]['sha256'] + '  ' + P[k]['file'])
P
np=$(wc -l < "$D/meta/parts.sha256"); [ "$(ls "$D/parts" | wc -l)" = "$np" ]
(cd "$D/parts" && sha256sum -c --quiet "$D/meta/parts.sha256")
(cd "$D/parts" && awk '{print $2}' "$D/meta/parts.sha256" | xargs cat) | zstd -q -d -c | tar -xf - -C "$D/tree"
cd "$D/tree"; M=$D/meta/$n.stream.sha256
grep -E '^[0-9a-f]{64}  ' "$M" > "$D/meta/files.sha256"; sha256sum -c --quiet "$D/meta/files.sha256"
hl=0; while IFS= read -r l; do a=${l#HARDLINK }; x=${a%%  *}; y=${a#*  }; [ "$x" -ef "$y" ]; hl=$((hl+1)); done < <(grep '^HARDLINK ' "$M" || true)
sl=0; while IFS= read -r l; do a=${l#SYMLINK }; x=${a%%  *}; y=${a#*  }; [ "$(readlink "$y")" = "$x" ]; sl=$((sl+1)); done < <(grep '^SYMLINK ' "$M" || true)
find . \( -type f -o -type l \) -printf '%P\n' | LC_ALL=C sort > "$D/meta/names.restored"
sed -E 's/^(HARDLINK .*|SYMLINK .*|[0-9a-f]{64})  //' "$M" | LC_ALL=C sort > "$D/meta/names.manifest"; cmp "$D/meta/names.restored" "$D/meta/names.manifest"
diff -rq --no-dereference "$D/tree/$1" "$B/$1" && d=equal
echo "{\"folder\":\"$1\",\"parts\":$np,\"files\":$(wc -l < "$D/meta/files.sha256"),\"hardlinks\":$hl,\"symlinks\":$sl,\"names_equal\":true,\"diff_with_disk\":\"$d\",\"seconds\":$(( $(date +%s)-t0 )),\"time\":\"$(date '+%F %T')\",\"result\":\"RESTORE OK\"}" | tee -a $W/restore.jsonl
