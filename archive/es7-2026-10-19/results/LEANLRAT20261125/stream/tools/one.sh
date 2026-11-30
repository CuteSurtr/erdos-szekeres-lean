#!/bin/bash
# one.sh KIND ID CNF WANTCNF PROOF WANTLRAT: check one kept proof with the fixed lrats (its SHA-256 is recorded in the line).
# The stream that the checker reads is hashed as well (SHA-256 of the raw LRAT), and compared with the recorded hash.
set -u
W=/home/jay/research/data/second-v2-20261130; X=/home/jay/research/data/formalize-20261122/lratstream/bin/lrats
kind=$1; id=$2; cnf=$3; want=$4; z=$5; wl=$6
[ -f $W/done/$kind-$id ] && exit 0
xs=$(sha256sum $X | cut -d' ' -f1); got=$(sha256sum $cnf | cut -d' ' -f1); t0=$(date +%s)
line=$(zstd -q -d -c $z | /usr/bin/time -f "%e %M" -o $W/$kind-$id.time $X $cnf 2>&1 | tail -1); t1=$(date +%s)
tm=$(tail -1 $W/$kind-$id.time); rm -f $W/$kind-$id.time
ls=$(zstd -q -d -c $z | sha256sum | cut -d' ' -f1)
v=no; case "$line" in "s VERIFIED UNSAT (LratS"*) v=yes;; esac
( flock 9; echo "{\"kind\":\"$kind\",\"id\":\"$id\",\"cnf\":\"$cnf\",\"cnf_sha256\":\"$got\",\"cnf_equal\":$([ $got = $want ] && echo true || echo false),\"lrat_sha256\":\"$ls\",\"lrat_equal\":$([ $ls = $wl ] && echo true || echo false),\"accepted\":\"$v\",\"line\":\"$line\",\"lrats_sha256\":\"$xs\",\"wall_s\":$((t1-t0)),\"time_s_kb\":\"$tm\",\"time\":\"$(date '+%F %T')\"}" >> $W/second.jsonl ) 9> $W/lock
[ $v = yes ] && [ $got = $want ] && [ $ls = $wl ] && touch $W/done/$kind-$id
