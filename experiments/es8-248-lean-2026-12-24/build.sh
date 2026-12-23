#!/bin/bash
# ./build.sh OUT       compile the 100 modules in the order of modules.txt into OUT, one Lean process at a time
# ./build.sh -r OUT    check the compiled modules again with the kernel at trust level 0
# LEAN_PATH must contain the prerequisites (README.md, "Build"). Peak memory 6 GB. -s 65536: Wide/A248T2 needs more stack than usual.
set -eu
replay=0; if [ "$1" = -r ]; then replay=1; shift; fi
out=$(realpath -m "$1"); cd "$(dirname "$0")"; export LEAN_PATH="$out:$LEAN_PATH"
for m in $(cat modules.txt); do
  f=${m//.//}; mkdir -p "$(dirname "$out/$f")"
  if [ $replay = 1 ]; then set -- --run Replay.lean "$m"; else set -- -o "$out/$f.olean" "$f.lean"; fi
  /usr/bin/time -f "$m wall=%es rss=%MKB" lean -j1 -s 65536 "$@"
done
echo DONE
