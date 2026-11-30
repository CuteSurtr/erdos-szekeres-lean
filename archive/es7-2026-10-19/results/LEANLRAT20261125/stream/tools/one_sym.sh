#!/bin/bash
# one_v2.sh NAME WANTCNF WANTLRAT: check one kept proof of resolve-sym-20261125 with the fixed lrats. The CNF is checked without its
# comment lines (EncB.parseDimacs has none); the SHA-256 of the CNF, of the checked text, of the raw LRAT stream and of lrats are recorded.
set -u
W=/home/jay/research/data/sym-second-20261130; S=/home/jay/research/data/resolve-sym-20261125; X=/home/jay/research/data/formalize-20261122/lratstream/bin/lrats
n=$1; wc=$2; wl=$3; c=$S/cnf/$n.cnf; z=$S/out/$n.lrat.zst; t=$(mktemp -d $W/tmp.XXXXXX); s=$t/$n.cnf
gc=$(sha256sum $c | cut -d' ' -f1); grep -v '^c' $c > $s; gs=$(sha256sum $s | cut -d' ' -f1); xs=$(sha256sum $X | cut -d' ' -f1); t0=$(date +%s)
line=$(zstd -q -d -c $z | $X $s 2>&1 | tail -1); t1=$(date +%s); gl=$(zstd -q -d -c $z | sha256sum | cut -d' ' -f1)
g2=$(sha256sum $s | cut -d' ' -f1); cm=$(grep -c '^c' $c); rm -r "$t"
v=no; case "$line" in "s VERIFIED UNSAT (LratS"*) v=yes;; esac
echo "{\"name\":\"$n\",\"cnf\":\"$c\",\"cnf_sha256\":\"$gc\",\"cnf_equal\":$([ $gc = $wc ] && echo true || echo false),\"comment_lines\":$cm,\"checked_sha256\":\"$gs\",\"checked_unchanged\":$([ $gs = $g2 ] && echo true || echo false),\"lrat_sha256\":\"$gl\",\"lrat_equal\":$([ $gl = $wl ] && echo true || echo false),\"accepted\":\"$v\",\"line\":\"${line%% /*}\",\"lrats_sha256\":\"$xs\",\"wall_s\":$((t1-t0)),\"time\":\"$(date '+%F %T')\"}" >> $W/second_v2.jsonl
