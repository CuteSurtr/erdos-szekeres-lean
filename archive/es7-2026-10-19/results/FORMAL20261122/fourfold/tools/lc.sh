#!/bin/bash
# lc.sh std|geo MODULE...: compile src/<Mod>.lean -> olean/<Mod>.olean (/usr/bin/time -v, log logs/build.log).
set -u
. /home/jay/research/data/formalize-20261122/fourfold/tools/env.sh
kind=$1; shift
case "$kind" in geo) export LEAN_PATH="$LP_GEO";; *) export LEAN_PATH="$LP_STD";; esac
cd "$W/src"
for mod in "$@"; do
  f="${mod//.//}.lean"; o="$W/olean/${mod//.//}.olean"; mkdir -p "$(dirname "$o")"
  echo "=== $(date -Is) $kind $mod ($(sha256sum "$f" | cut -c1-16))" >> "$W/logs/build.log"
  /usr/bin/time -v "$LEAN" -j2 -R "$W/src" -o "$o" "$f" > "$W/logs/last_${mod##*.}.out" 2> "$W/logs/last.time"
  rc=$?
  cat "$W/logs/last_${mod##*.}.out" >> "$W/logs/build.log"
  grep -E "Elapsed|Maximum resident" "$W/logs/last.time" >> "$W/logs/build.log"
  echo "rc=$rc" >> "$W/logs/build.log"
  [ $rc -ne 0 ] && { rm -f "$o"; echo "FAILED $mod"; head -40 "$W/logs/last_${mod##*.}.out"; exit $rc; }
done
echo OK
