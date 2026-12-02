#!/bin/bash
# backup_sources.sh: copy what exists only on this disk (uncommitted repository edits, untracked records, small state files) to Drive _sources/<time>
set -e; T=$(date +%Y%m%d-%H%M); D=/home/jay/research/data/drive-archive-20261130/sources/$T; R=/home/jay/research/lean/erdos-szekeres-lean; mkdir -p $D; cd $R
git diff HEAD > $D/repo-diff.patch; git status --short > $D/git-status.txt; git rev-parse HEAD > $D/git-head.txt
git ls-files --others --exclude-standard | tar --sort=name --format=posix -T - -cf - | zstd -q -10 -o $D/repo-untracked.tar.zst
cd /home/jay/research/data && tar --sort=name --format=posix --ignore-failed-read -cf - formalize-20261201/PLAN.md formalize-20261201/d11/run.py formalize-20261201/d11/results.jsonl drive-archive-20261130/tools drive-archive-20261130/cleanup drive-archive-20261130/*.jsonl drive-archive-20261130/RESTORE.md 2>/dev/null | zstd -q -10 -o $D/state.tar.zst
(cd $D && sha256sum *.patch *.txt *.zst > SHA256SUMS); rclone copy --low-level-retries 50 $D gdrive:erdos-szekeres-archive/_sources/$T && rclone check --one-way $D gdrive:erdos-szekeres-archive/_sources/$T 2>&1 | grep -E 'differences|matching'
