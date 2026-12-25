#!/bin/bash
# ./build.sh OUT       compile the 43 modules in the order of modules.txt into OUT, one Lean process at a time
# ./build.sh -r OUT    check the compiled modules again with the kernel at trust level 0
# OUT must already contain the modules of ../es8-248-lean-2026-12-24 and ../es8-247-lean-2026-12-25, and LEAN_PATH their
# prerequisites (README.md, "Build"). All three packages have modules in common folders; Lean looks for a folder in one place only,
# so all go into one OUT. Peak memory 6 GB.
set -eu
replay=0; if [ "$1" = -r ]; then replay=1; shift; fi
out=$(realpath -m "$1"); cd "$(dirname "$0")"; export LEAN_PATH="$out:$LEAN_PATH"
[ -f "$out/Wide/Interval.olean" ] || { echo "build ../es8-248-lean-2026-12-24 into $out first"; exit 1; }
[ -f "$out/Split/EndsCount.olean" ] || { echo "build ../es8-247-lean-2026-12-25 into $out first"; exit 1; }
for m in $(cat modules.txt); do
  f=${m//.//}; mkdir -p "$(dirname "$out/$f")"
  if [ $replay = 1 ]; then set -- --run ../es8-248-lean-2026-12-24/Replay.lean "$m"; else set -- -o "$out/$f.olean" "$f.lean"; fi
  /usr/bin/time -f "$m wall=%es rss=%MKB" lean -j1 -s 65536 "$@"
done
echo DONE
